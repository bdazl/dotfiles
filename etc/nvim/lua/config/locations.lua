-- Quickfix-based picker for LSP location results (references, implementations, ...).
--
-- The list opens with focus, preselects the entry at the cursor and previews
-- each entry in the originating window as the selection moves. <CR> accepts
-- and closes the list; q/<Esc> restore the original view and close it.
-- While the list is open, every listed range is highlighted in the previewed
-- buffers, the selected one more strongly.

local M = {}

local group = vim.api.nvim_create_augroup('UserLocationPicker', { clear = true })
local ns = vim.api.nvim_create_namespace('UserLocationPicker')
local ns_current = vim.api.nvim_create_namespace('UserLocationPickerCurrent')

-- Highlight the range of a quickfix item; columns are 1-based, end exclusive
local function highlight(item, namespace, hl_group, priority)
    if item.end_lnum == 0 then
        return
    end
    pcall(vim.api.nvim_buf_set_extmark, item.bufnr, namespace, item.lnum - 1, math.max(item.col - 1, 0), {
        end_row = item.end_lnum - 1,
        end_col = math.max(item.end_col - 1, 0),
        hl_group = hl_group,
        priority = priority,
        strict = false,
    })
end

-- Treesitter node types treated as "functions" for centering
local scope_patterns = { 'function', 'method', 'class', 'struct', 'impl', 'interface', 'type_spec', 'type_declaration' }

local function is_scope(node)
    local t = node:type()
    for _, p in ipairs(scope_patterns) do
        if t:find(p, 1, true) then
            return true
        end
    end
    return false
end

local function enclosing_scope(buf, row, col)
    local ok, parser = pcall(vim.treesitter.get_parser, buf, nil, { error = false })
    if not ok or not parser then
        return nil
    end
    pcall(parser.parse, parser, { row, row + 1 })
    local ok_node, node = pcall(vim.treesitter.get_node, { bufnr = buf, pos = { row, col }, ignore_injections = false })
    if not ok_node then
        return nil
    end
    while node do
        if is_scope(node) then
            local srow, _, erow, _ = node:range()
            return srow + 1, erow + 1
        end
        node = node:parent()
    end
    return nil
end

-- Scroll so the enclosing function is centered when it fits in the window,
-- otherwise keep the target near the top with the function header in view.
local function smart_center(win, lnum, col)
    local buf = vim.api.nvim_win_get_buf(win)
    local height = vim.api.nvim_win_get_height(win)
    local last = vim.api.nvim_buf_line_count(buf)
    local fstart, fend = enclosing_scope(buf, lnum - 1, col)

    local top
    if fstart and fend - fstart + 1 <= height then
        top = fstart - math.floor((height - (fend - fstart + 1)) / 2)
    elseif fstart then
        top = math.max(fstart, lnum - math.floor(height / 4))
    else
        top = lnum - math.floor(height / 2)
    end
    top = math.max(1, math.min(top, last - height + 1))

    vim.api.nvim_win_call(win, function()
        vim.fn.winrestview({ topline = top, lnum = lnum, col = col })
    end)
end

local function show(win, item)
    local buf = item.bufnr
    if not vim.api.nvim_buf_is_loaded(buf) then
        vim.fn.bufload(buf)
    end
    vim.bo[buf].buflisted = true
    if vim.api.nvim_win_get_buf(win) ~= buf then
        vim.api.nvim_win_set_buf(win, buf)
    end
    local lnum = math.min(item.lnum, vim.api.nvim_buf_line_count(buf))
    local col = math.max((item.col or 1) - 1, 0)
    vim.api.nvim_win_set_cursor(win, { lnum, col })
    smart_center(win, lnum, col)
end

-- Jump in the current window, recording the origin in the jumplist
local function jump(item)
    vim.cmd("normal! m'")
    show(vim.api.nvim_get_current_win(), item)
end

local function initial_index(items, buf, lnum)
    local best, best_dist = 1, math.huge
    for i, item in ipairs(items) do
        if item.bufnr == buf then
            local dist = math.abs(item.lnum - lnum)
            if dist < best_dist then
                best, best_dist = i, dist
            end
        end
    end
    return best
end

function M.on_list(opts)
    local origin_win = vim.api.nvim_get_current_win()
    local origin_buf = vim.api.nvim_get_current_buf()
    local origin_view = vim.fn.winsaveview()

    vim.fn.setqflist({}, ' ', { title = opts.title, items = opts.items, context = opts.context })
    local qf = vim.fn.getqflist({ id = 0, items = 1 })
    local items = qf.items

    if #items == 0 then
        return
    end
    if #items == 1 then
        jump(items[1])
        return
    end

    -- Buffers that were not loaded before previewing; unloaded again unless kept
    local preloaded = {}
    for _, item in ipairs(items) do
        if not vim.api.nvim_buf_is_loaded(item.bufnr) then
            preloaded[item.bufnr] = vim.bo[item.bufnr].buflisted
        end
    end

    local idx = initial_index(items, origin_buf, origin_view.lnum)
    vim.fn.setqflist({}, 'a', { id = qf.id, idx = idx })

    vim.cmd('botright copen')
    local qf_win = vim.api.nvim_get_current_win()
    local qf_buf = vim.api.nvim_get_current_buf()
    vim.api.nvim_win_set_cursor(qf_win, { idx, 0 })

    -- Buffers holding highlights, marked once when first previewed
    local marked = {}

    local function preview(item)
        show(origin_win, item)
        local buf = item.bufnr
        if not marked[buf] then
            marked[buf] = true
            for _, other in ipairs(items) do
                if other.bufnr == buf then
                    highlight(other, ns, 'LspReferenceText', 200)
                end
            end
        end
        for b in pairs(marked) do
            vim.api.nvim_buf_clear_namespace(b, ns_current, 0, -1)
        end
        highlight(item, ns_current, 'CurSearch', 210)
    end

    local function cleanup()
        vim.api.nvim_clear_autocmds({ group = group })
        for buf in pairs(marked) do
            if vim.api.nvim_buf_is_valid(buf) then
                vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
                vim.api.nvim_buf_clear_namespace(buf, ns_current, 0, -1)
            end
        end
        marked = {}
        for _, lhs in ipairs({ '<CR>', 'q', '<Esc>' }) do
            pcall(vim.keymap.del, 'n', lhs, { buffer = qf_buf })
        end
    end

    local function release_previews(keep)
        for buf, was_listed in pairs(preloaded) do
            if buf ~= keep and vim.api.nvim_buf_is_loaded(buf)
                and not vim.bo[buf].modified and #vim.fn.win_findbuf(buf) == 0 then
                -- Unload rather than wipe so the quickfix entries stay valid
                if pcall(vim.api.nvim_buf_delete, buf, { unload = true }) then
                    vim.bo[buf].buflisted = was_listed
                end
            end
        end
    end

    local function current_item()
        return items[vim.api.nvim_win_get_cursor(qf_win)[1]]
    end

    local function finish(accept)
        cleanup()
        local item = current_item()
        if vim.api.nvim_win_is_valid(origin_win) then
            vim.api.nvim_set_current_win(origin_win)
            -- Restore the origin first so the jumplist records it
            vim.api.nvim_win_set_buf(origin_win, origin_buf)
            vim.fn.winrestview(origin_view)
            if accept and item then
                vim.fn.setqflist({}, 'a', { id = qf.id, idx = vim.api.nvim_win_get_cursor(qf_win)[1] })
                jump(item)
            end
        end
        if vim.api.nvim_win_is_valid(qf_win) then
            vim.api.nvim_win_close(qf_win, false)
        end
        release_previews(accept and item and item.bufnr or origin_buf)
    end

    vim.api.nvim_create_autocmd('CursorMoved', {
        group = group,
        buffer = qf_buf,
        -- Nested so loading a previewed buffer runs BufRead (filetype detection)
        nested = true,
        callback = function()
            if vim.fn.getqflist({ id = 0 }).id ~= qf.id or not vim.api.nvim_win_is_valid(origin_win) then
                cleanup()
                return
            end
            local row = vim.api.nvim_win_get_cursor(qf_win)[1]
            -- Move the current-entry highlight (QuickFixLine) along with the cursor
            vim.fn.setqflist({}, 'a', { id = qf.id, idx = row })
            local item = items[row]
            if item and item.valid == 1 then
                preview(item)
            end
        end,
    })
    -- The list was closed some other way: keep the previewed location
    vim.api.nvim_create_autocmd('WinClosed', {
        group = group,
        pattern = tostring(qf_win),
        callback = cleanup,
    })

    local map_opts = { buffer = qf_buf, nowait = true }
    vim.keymap.set('n', '<CR>', function() finish(true) end, map_opts)
    vim.keymap.set('n', 'q', function() finish(false) end, map_opts)
    vim.keymap.set('n', '<Esc>', function() finish(false) end, map_opts)

    preview(items[idx])
end

return M
