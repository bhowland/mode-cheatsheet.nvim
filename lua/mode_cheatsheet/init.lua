-- mode-cheatsheet.nvim
-- A column on the right edge that stays open and switches its list of
-- commands whenever the editor mode changes.
-- https://github.com/bhowland/mode-cheatsheet.nvim

local M = {}

-- Each entry: { action name, key combo, short description }
-- A { section = "Name" } entry starts a new group with a heading.
local DEFAULT_SHEETS = {
  normal = {
    title = "NORMAL",
    { section = "Move" },
    { "Word forward / back", "w / b", "Next / previous word start" },
    { "Word end", "e", "Jump to end of the word" },
    { "Line start / end", "^ / $", "First char / end of line" },
    { "File top / bottom", "gg / G", "Jump to start / end of file" },
    { "Go to line", "42G", "Jump to line 42" },
    { "Paragraph", "{ / }", "Previous / next blank line" },
    { "Matching bracket", "%", "Jump between ( ) [ ] { }" },
    { "Half page", "Ctrl-d / Ctrl-u", "Scroll down / up half a page" },
    { "Center screen", "zz", "Put cursor line in the middle" },
    { "Find char", "f / t", "Jump to / before a char" },
    { "Jump anywhere", "s", "Flash: type chars, pick label" },
    { "Jump back", "Ctrl-o / Ctrl-i", "Previous / next jump spot" },
    { section = "Insert" },
    { "Insert before", "i", "Start typing at the cursor" },
    { "Insert after", "a", "Start typing after the cursor" },
    { "Line start / end", "I / A", "Type at start / end of line" },
    { "New line", "o / O", "Open line below / above" },
    { section = "Edit" },
    { "Change word", "ciw", "Replace the word under cursor" },
    { "Change in quotes", "ci\"", "Replace text inside \"...\"" },
    { "Change to end", "C", "Replace rest of the line" },
    { "Delete line", "dd", "Cut the whole line" },
    { "Delete to end", "D", "Cut rest of the line" },
    { "Delete char", "x", "Cut the char under cursor" },
    { "Replace char", "r", "Overwrite one char" },
    { "Join lines", "J", "Pull next line onto this one" },
    { "Yank line", "yy", "Copy the whole line" },
    { "Yank word", "yiw", "Copy the word under cursor" },
    { "Paste", "p / P", "Paste after / before cursor" },
    { "Repeat", ".", "Do the last change again" },
    { "Undo / Redo", "u / Ctrl-r", "Step back / forward in history" },
    { "Indent", ">> / <<", "Shift line right / left" },
    { "Comment line", "gcc", "Comment / uncomment line" },
    { "Toggle case", "~", "Flip case of char" },
    { section = "Search" },
    { "Search", "/ then n", "Find text, n jumps to next" },
    { "Previous match", "N", "Jump to previous match" },
    { "Word under cursor", "*", "Search for this word" },
    { "Clear highlight", "Esc", "Remove search highlight" },
    { "Find & replace", "Space s r", "Replace across files" },
    { section = "Files & buffers" },
    { "Find file", "Space Space", "Fuzzy-find files in project" },
    { "Search text", "Space /", "Grep across the project" },
    { "Recent files", "Space f r", "Files you opened lately" },
    { "File explorer", "Space e", "Toggle the file tree" },
    { "Open buffers", "Space ,", "Pick from open files" },
    { "Prev / next buffer", "Shift-h / l", "Cycle through open files" },
    { "Close buffer", "Space b d", "Close the current file" },
    { "Save", "Ctrl-s", "Write the file" },
    { "Quit all", "Space q q", "Close Neovim" },
    { section = "Code" },
    { "Go to definition", "gd", "Jump to where it's defined" },
    { "References", "gr", "List every use" },
    { "Hover docs", "K", "Show docs for the symbol" },
    { "Code action", "Space c a", "Quick fixes and refactors" },
    { "Rename", "Space c r", "Rename symbol everywhere" },
    { "Format", "Space c f", "Format the file" },
    { "Next problem", "] d / [ d", "Next / previous diagnostic" },
    { "Problem list", "Space x x", "All diagnostics (Trouble)" },
    { section = "Windows & tools" },
    { "Split right", "Space |", "Open a vertical split" },
    { "Split below", "Space -", "Open a horizontal split" },
    { "Move window", "Ctrl-h/j/k/l", "Go to the window that way" },
    { "Close window", "Space w d", "Close the current split" },
    { "Lazygit", "Space g g", "Git UI for the project" },
    { "Keymaps", "Space s k", "Search every keymap" },
    { section = "Marks & macros" },
    { "Set mark", "ma", "Remember this spot as a" },
    { "Go to mark", "'a", "Jump back to mark a" },
    { "Record macro", "qa ... q", "Record keys into a" },
    { "Play macro", "@a / @@", "Replay a / the last macro" },
  },
  insert = {
    title = "INSERT",
    { section = "Leave & save" },
    { "Back to normal", "Esc", "Leave insert mode" },
    { "Save", "Ctrl-s", "Write the file, stay typing" },
    { "One normal cmd", "Ctrl-o", "Run one command, then back" },
    { "Center screen", "Ctrl-o zz", "Recenter without leaving" },
    { section = "Delete" },
    { "Delete char back", "Ctrl-h", "Same as Backspace" },
    { "Delete word", "Ctrl-w", "Delete the word before cursor" },
    { "Delete to start", "Ctrl-u", "Delete back to line start" },
    { section = "Insert text" },
    { "Paste register", "Ctrl-r \"", "Insert yanked text" },
    { "Paste clipboard", "Ctrl-r +", "Insert system clipboard" },
    { "Calculate", "Ctrl-r =", "Type math, insert the result" },
    { "Repeat last insert", "Ctrl-a", "Type what you typed last time" },
    { "Literal key", "Ctrl-v", "Insert next key as-is (Tab..)" },
    { "Special char", "Ctrl-k", "Digraph: e' gives é" },
    { section = "Layout" },
    { "Indent / dedent", "Ctrl-t / Ctrl-d", "Shift the current line" },
    { section = "Completion" },
    { "Show suggestions", "Ctrl-Space", "Open the completion menu" },
    { "Next / previous", "Ctrl-n / Ctrl-p", "Move through the menu" },
    { "Accept", "Enter", "Use the selected completion" },
    { "Close menu", "Ctrl-e", "Dismiss completion menu" },
    { "Complete path", "Ctrl-x Ctrl-f", "Complete a file name" },
  },
  visual = {
    title = "VISUAL",
    { section = "Select" },
    { "Back to normal", "Esc", "Clear the selection" },
    { "Word / paragraph", "iw / ip", "Select inner word / paragraph" },
    { "Inside brackets", "i( / i{", "Select inside () or {}" },
    { "Inside quotes", "i\" / i'", "Select inside quotes" },
    { "Around", "a( / aw", "Include brackets / space" },
    { "Inside tag", "it / at", "HTML tag contents / whole tag" },
    { "Other end", "o", "Move to other end of selection" },
    { "Line select", "V", "Switch to whole-line selection" },
    { "Block select", "Ctrl-v", "Select a rectangle" },
    { "Reselect", "gv", "Select the last selection again" },
    { section = "Act" },
    { "Yank", "y", "Copy the selection" },
    { "Delete", "d", "Cut the selection" },
    { "Change", "c", "Replace selection, insert mode" },
    { "Paste over", "p", "Replace with yanked text" },
    { "Replace chars", "r", "Overwrite each char with one" },
    { "Indent / dedent", "> / <", "Shift selected lines" },
    { "Reindent", "=", "Fix indentation automatically" },
    { "Upper / lower", "U / u", "Change case of selection" },
    { "Toggle case", "~", "Flip upper / lower case" },
    { "Join lines", "J", "Merge selected lines" },
    { "Comment", "gc", "Comment / uncomment lines" },
    { "Command on lines", ":", "Run : command on selection" },
    { "Block insert", "Ctrl-v I", "Type on every line at once" },
  },
  command = {
    title = "COMMAND",
    { section = "Editing the line" },
    { "Run", "Enter", "Execute the command" },
    { "Cancel", "Esc", "Back to normal mode" },
    { "History", "Up / Down", "Previous / next command" },
    { "Complete", "Tab", "Complete command or path" },
    { "Paste word", "Ctrl-r Ctrl-w", "Insert word under cursor" },
    { "Edit in a window", "Ctrl-f", "Edit command like normal text" },
    { section = "Files" },
    { "Save", ":w", "Write the file" },
    { "Save & quit", ":wq", "Write and close" },
    { "Quit no save", ":q!", "Close, discard changes" },
    { "Open file", ":e path", "Edit another file" },
    { "Reload file", ":e!", "Discard changes, reload" },
    { section = "Text" },
    { "Replace all", ":%s/a/b/g", "Swap a for b in file" },
    { "Replace & confirm", ":%s/a/b/gc", "Ask before each swap" },
    { "Delete matching", ":g/pat/d", "Delete lines with pat" },
    { "Sort lines", ":sort", "Sort the file or selection" },
    { "Go to line", ":42", "Jump to line 42" },
    { "Clear highlight", ":noh", "Remove search highlight" },
    { "Shell command", ":!cmd", "Run a terminal command" },
    { "Repeat last", "@:", "Run the last : command again" },
  },
  replace = {
    title = "REPLACE",
    { "Back to normal", "Esc", "Stop overwriting" },
    { "Undo char", "Backspace", "Restore the original char" },
  },
  terminal = {
    title = "TERMINAL",
    { section = "Leave" },
    { "Normal mode", "Ctrl-\\ Ctrl-n", "Scroll and copy terminal text" },
    { "One normal cmd", "Ctrl-\\ Ctrl-o", "Run one command, then back" },
    { "Back to typing", "i", "From normal mode, resume shell" },
    { section = "Shell" },
    { "Stop command", "Ctrl-c", "Interrupt what's running" },
    { "Clear screen", "Ctrl-l", "Wipe the terminal output" },
    { "Search history", "Ctrl-r", "Find a past command" },
    { "Exit shell", "Ctrl-d", "Close the terminal" },
  },
}

local SHEETS = DEFAULT_SHEETS

local config = {
  -- Show the column as soon as setup() runs.
  enabled = true,
  -- Columns that must stay free for code; narrower than this and it hides.
  min_editor_width = 60,
  -- Set any key to false to skip mapping it.
  keys = {
    toggle = "<leader>uk",
    scroll_down = "<C-M-d>",
    scroll_up = "<C-M-u>",
  },
  -- Replace a mode's list: { normal = {...}, insert = {...}, visual = {...},
  -- command = {...}, replace = {...}, terminal = {...} }. Same shape as DEFAULT_SHEETS.
  sheets = nil,
  -- Mode changes in these windows leave the column as it was, so typing in
  -- a picker's search box doesn't switch it to the Insert list.
  ignore_filetypes = {
    "snacks_picker_input",
    "snacks_picker_list",
    "snacks_input",
    "TelescopePrompt",
    "fzf",
    "neo-tree-popup",
    "lazy",
    "mason",
  },
}

local function sheet_for_mode(mode)
  local m = mode:sub(1, 1)
  if m == "i" then
    return SHEETS.insert
  elseif m == "v" or m == "V" or m == "\22" or m == "s" or m == "S" or m == "\19" then
    return SHEETS.visual
  elseif m == "c" then
    return SHEETS.command
  elseif m == "R" then
    return SHEETS.replace
  elseif m == "t" then
    return SHEETS.terminal
  end
  return SHEETS.normal
end

local ns = vim.api.nvim_create_namespace("mode_cheatsheet")
local ns_more = vim.api.nvim_create_namespace("mode_cheatsheet_more")
local FILETYPE = "mode_cheatsheet"
local state = { enabled = true, buf = nil, sheet = nil, closing = false }

local function compute_width()
  local w = 0
  for _, sheet in pairs(SHEETS) do
    for _, item in ipairs(sheet) do
      if item.section then
        w = math.max(w, vim.fn.strdisplaywidth(item.section) + 4)
      else
        w = math.max(w, vim.fn.strdisplaywidth(item[1]) + vim.fn.strdisplaywidth(item[2]) + 3)
        w = math.max(w, vim.fn.strdisplaywidth(item[3]) + 2)
      end
    end
  end
  return w
end

local PAD = 1 -- blank columns on each side of the text
local INNER, WIDTH = 0, 0
local PAD_STR = string.rep(" ", PAD)

-- Each block is one heading or one entry (action line + description line).
-- Marks are { row-in-block, start col, end col, highlight }.
local function blocks_for(sheet)
  local blocks = {}
  for _, item in ipairs(sheet) do
    if item.section then
      local text = PAD_STR .. item.section
      table.insert(blocks, {
        section = true,
        lines = { "", text },
        marks = { { 1, PAD, #text, "ModeCheatsheetSection" } },
      })
    else
      local name, keys, desc = item[1], item[2], item[3]
      local gap = INNER - vim.fn.strdisplaywidth(name) - vim.fn.strdisplaywidth(keys)
      local first = PAD_STR .. name .. string.rep(" ", math.max(gap, 1)) .. keys
      local second = PAD_STR .. "  " .. desc
      table.insert(blocks, {
        lines = { first, second },
        marks = {
          { 0, PAD, PAD + #name, "ModeCheatsheetAction" },
          { 0, #first - #keys, #first, "ModeCheatsheetKeys" },
          { 1, 0, #second, "ModeCheatsheetDesc" },
        },
      })
    end
  end
  return blocks
end

local function render(sheet)
  local title = sheet.title
  local left = math.floor((INNER - #title) / 2)
  local lines = { "", PAD_STR .. string.rep(" ", left) .. title, "" }
  local marks = { { 1, 0, #lines[2], "ModeCheatsheetTitle" } }
  for i, block in ipairs(blocks_for(sheet)) do
    local first_line = 1
    -- No blank spacer above the first heading; the title already has one.
    if i == 1 and block.section then
      first_line = 2
    end
    local base = #lines - (first_line - 1)
    for n = first_line, #block.lines do
      table.insert(lines, block.lines[n])
    end
    for _, m in ipairs(block.marks) do
      if m[1] + 1 >= first_line then
        table.insert(marks, { base + m[1], m[2], m[3], m[4] })
      end
    end
  end
  table.insert(lines, "")
  return lines, marks
end

local function set_highlights()
  vim.api.nvim_set_hl(0, "ModeCheatsheetAction", { link = "Normal", default = true })
  vim.api.nvim_set_hl(0, "ModeCheatsheetKeys", { link = "Special", default = true })
  vim.api.nvim_set_hl(0, "ModeCheatsheetDesc", { link = "Comment", default = true })
  vim.api.nvim_set_hl(0, "ModeCheatsheetTitle", { link = "Title", default = true })
  vim.api.nvim_set_hl(0, "ModeCheatsheetSection", { link = "Function", default = true })
  vim.api.nvim_set_hl(0, "ModeCheatsheetMore", { link = "Special", default = true })
end

local function ensure_buf()
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    return state.buf
  end
  state.buf = vim.api.nvim_create_buf(false, true)
  vim.bo[state.buf].bufhidden = "hide"
  vim.bo[state.buf].filetype = FILETYPE
  return state.buf
end

-- The cheatsheet window in the current tab, if any.
local function find_win()
  for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_win_get_buf(w) == state.buf then
      return w
    end
  end
end

local function close_all()
  if not (state.buf and vim.api.nvim_buf_is_valid(state.buf)) then
    return
  end
  state.closing = true
  for _, w in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_buf(w) == state.buf then
      pcall(vim.api.nvim_win_close, w, true)
    end
  end
  state.closing = false
end

local function close_here()
  local w = find_win()
  if w then
    state.closing = true
    pcall(vim.api.nvim_win_close, w, true)
    state.closing = false
  end
end

-- Show "more" arrows when part of the list is scrolled out of view.
local function update_more(win)
  local buf = ensure_buf()
  vim.api.nvim_buf_clear_namespace(buf, ns_more, 0, -1)
  local info = vim.fn.getwininfo(win)[1]
  if not info then
    return
  end
  local total = vim.api.nvim_buf_line_count(buf)
  if info.topline > 1 then
    vim.api.nvim_buf_set_extmark(buf, ns_more, info.topline - 1, 0, {
      virt_text = { { "▲ more ", "ModeCheatsheetMore" } },
      virt_text_pos = "right_align",
    })
  end
  if info.botline < total then
    vim.api.nvim_buf_set_extmark(buf, ns_more, info.botline - 1, 0, {
      virt_text = { { "▼ more ", "ModeCheatsheetMore" } },
      virt_text_pos = "right_align",
    })
  end
end

local function fill(win, mode)
  local sheet = sheet_for_mode(mode or vim.api.nvim_get_mode().mode)
  local buf = ensure_buf()
  -- Remember how far each mode's list was scrolled.
  if state.sheet and vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == buf then
    state.sheet._top = vim.fn.getwininfo(win)[1].topline
  end
  state.sheet = sheet
  local lines, marks = render(sheet)
  vim.bo[buf].modifiable = true
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  for _, m in ipairs(marks) do
    vim.api.nvim_buf_set_extmark(buf, ns, m[1], m[2], { end_col = m[3], hl_group = m[4] })
  end
  vim.api.nvim_win_call(win, function()
    vim.fn.winrestview({ topline = sheet._top or 1, lnum = sheet._top or 1, col = 0 })
  end)
  update_more(win)
end

local function open_win()
  local win = vim.api.nvim_open_win(ensure_buf(), false, {
    split = "right",
    win = -1, -- far right edge of the whole editor
    width = WIDTH,
    focusable = false,
  })
  local wo = vim.wo[win]
  wo.winfixwidth = true
  wo.winfixbuf = true
  wo.number = false
  wo.relativenumber = false
  wo.signcolumn = "no"
  wo.foldcolumn = "0"
  wo.statuscolumn = ""
  wo.cursorline = false
  wo.wrap = false
  wo.list = false
  wo.spell = false
  wo.fillchars = "eob: "
  wo.winhighlight = "Normal:NormalFloat,EndOfBuffer:NormalFloat"
  return win
end

local function show(mode)
  if not state.enabled then
    return
  end
  if vim.o.columns < WIDTH + config.min_editor_width then
    close_all()
    return
  end
  local win = find_win()
  if win then
    vim.api.nvim_win_set_width(win, WIDTH)
  else
    win = open_win()
  end
  fill(win, mode)
end

-- Scroll the column by `count` lines (negative scrolls up) without focusing it.
function M.scroll(count)
  local win = find_win()
  if not win then
    return
  end
  local buf = ensure_buf()
  local height = vim.api.nvim_win_get_height(win)
  local max_top = math.max(1, vim.api.nvim_buf_line_count(buf) - height + 1)
  local top = vim.fn.getwininfo(win)[1].topline
  local new_top = math.max(1, math.min(max_top, top + count))
  vim.api.nvim_win_call(win, function()
    vim.fn.winrestview({ topline = new_top, lnum = new_top, col = 0 })
  end)
  update_more(win)
end

function M.toggle()
  state.enabled = not state.enabled
  if state.enabled then
    show()
  else
    close_all()
  end
end

-- True when `win` is the last window in its tab showing a real file.
local function last_real_window(win)
  local tab = vim.api.nvim_win_get_tabpage(win)
  for _, w in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
    if w ~= win and vim.api.nvim_win_get_config(w).relative == "" then
      local b = vim.api.nvim_win_get_buf(w)
      if b ~= state.buf and vim.bo[b].buftype == "" then
        return false
      end
    end
  end
  return true
end

function M.setup(opts)
  -- Work on a copy: lazy.nvim may call setup() again with the same table.
  opts = vim.deepcopy(opts or {})
  local sheets = opts.sheets
  local ignore = opts.ignore_filetypes
  opts.sheets = nil
  opts.ignore_filetypes = nil
  config = vim.tbl_deep_extend("force", config, opts)
  -- A list replaces the default list rather than merging into it.
  if ignore then
    config.ignore_filetypes = ignore
  end

  SHEETS = vim.deepcopy(DEFAULT_SHEETS)
  for mode, sheet in pairs(sheets or {}) do
    sheet.title = sheet.title or mode:upper()
    SHEETS[mode] = sheet
  end
  INNER = compute_width()
  WIDTH = INNER + PAD * 2
  state.enabled = config.enabled
  state.sheet = nil
  if not state.enabled then
    close_all()
  end

  set_highlights()
  local group = vim.api.nvim_create_augroup("mode_cheatsheet", { clear = true })

  vim.api.nvim_create_autocmd("ModeChanged", {
    group = group,
    callback = function()
      local mode = vim.v.event.new_mode
      if not state.enabled or mode:sub(1, 2) == "no" then
        return
      end
      if vim.bo.buftype == "prompt" or vim.tbl_contains(config.ignore_filetypes or {}, vim.bo.filetype) then
        return
      end
      if sheet_for_mode(mode) ~= state.sheet or not find_win() then
        show(mode)
        if mode:sub(1, 1) == "c" then
          vim.cmd.redraw()
        end
      end
    end,
  })

  -- Keep the column in every tab and the right width after a resize.
  vim.api.nvim_create_autocmd({ "VimResized", "TabEnter", "WinResized" }, {
    group = group,
    callback = function()
      vim.schedule(function()
        show()
      end)
    end,
  })

  -- Never let the cursor land in the column (e.g. Ctrl-w l): bounce back.
  vim.api.nvim_create_autocmd("WinEnter", {
    group = group,
    callback = function()
      if vim.api.nvim_get_current_buf() == state.buf then
        vim.schedule(function()
          if vim.api.nvim_get_current_buf() == state.buf then
            vim.cmd("wincmd p")
            if vim.api.nvim_get_current_buf() == state.buf then
              vim.cmd("wincmd h")
            end
          end
        end)
      end
    end,
  })

  -- `:q` on the last file window: take the column with it so Neovim exits.
  vim.api.nvim_create_autocmd("QuitPre", {
    group = group,
    callback = function()
      local win = vim.api.nvim_get_current_win()
      if vim.api.nvim_win_get_buf(win) ~= state.buf and last_real_window(win) then
        close_here()
      end
    end,
  })

  -- Closed by hand (e.g. :only or Ctrl-w o): stay closed until toggled back on.
  vim.api.nvim_create_autocmd("WinClosed", {
    group = group,
    callback = function(ev)
      local win = tonumber(ev.match)
      if not state.closing and win and vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == state.buf then
        state.enabled = false
      end
    end,
  })

  -- Keep the column out of saved sessions (persistence.nvim).
  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "PersistenceSavePre",
    callback = close_all,
  })
  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = { "PersistenceSavePost", "PersistenceLoadPost" },
    callback = function()
      show()
    end,
  })

  vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_highlights })

  vim.api.nvim_create_user_command("ModeCheatsheet", M.toggle, { desc = "Toggle Mode Cheatsheet" })

  local keys = config.keys or {}
  if keys.toggle then
    vim.keymap.set("n", keys.toggle, M.toggle, { desc = "Toggle Mode Cheatsheet" })
  end
  local function half()
    local win = find_win()
    return win and math.max(1, math.floor(vim.api.nvim_win_get_height(win) / 2)) or 10
  end
  local modes = { "n", "i", "v", "s", "x" }
  if keys.scroll_down then
    vim.keymap.set(modes, keys.scroll_down, function() M.scroll(half()) end, { desc = "Scroll Mode Cheatsheet Down" })
  end
  if keys.scroll_up then
    vim.keymap.set(modes, keys.scroll_up, function() M.scroll(-half()) end, { desc = "Scroll Mode Cheatsheet Up" })
  end

  -- Mouse-wheel scrolling: keep the "more" arrows in step.
  vim.api.nvim_create_autocmd("WinScrolled", {
    group = group,
    callback = function()
      local win = find_win()
      if win and vim.v.event[tostring(win)] then
        update_more(win)
      end
    end,
  })

  show()
end

return M
