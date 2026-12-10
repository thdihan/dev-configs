-- Compile & run the current file in a terminal split.
--   :Run          run (stdin from the terminal — you can type input)
--   :Run input    run with stdin from input.txt next to the file
local M = {}

--- Pick a real GCC on macOS (`g++` there is Apple clang, which lacks <bits/stdc++.h>).
function M.cxx()
  for v = 17, 11, -1 do
    if vim.fn.executable("g++-" .. v) == 1 then
      return "g++-" .. v
    end
  end
  return "g++"
end

function M.cc()
  for v = 17, 11, -1 do
    if vim.fn.executable("gcc-" .. v) == 1 then
      return "gcc-" .. v
    end
  end
  return "gcc"
end

M.cxxflags = { "-std=c++20", "-O2", "-Wall", "-Wextra", "-Wshadow", "-DLOCAL" }

local function esc(s)
  return vim.fn.shellescape(s)
end

--- Build the shell command for a file. Returns compile+run command string or nil.
--- Uses names relative to the file's folder (the terminal starts there), so the command stays readable.
function M.command(file, ft)
  file = vim.fn.fnamemodify(file, ":t")
  local out = "./" .. vim.fn.fnamemodify(file, ":r")
  local by_ft = {
    cpp = function()
      return ("%s %s -o %s %s && %s"):format(M.cxx(), table.concat(M.cxxflags, " "), esc(out), esc(file), esc(out))
    end,
    c = function()
      return ("%s -std=c17 -O2 -Wall -DLOCAL -o %s %s -lm && %s"):format(M.cc(), esc(out), esc(file), esc(out))
    end,
    python = function() return "python3 " .. esc(file) end,
    go = function() return "go run " .. esc(file) end,
    javascript = function() return "node " .. esc(file) end,
    typescript = function() return "npx --yes tsx " .. esc(file) end,
    lua = function() return "nvim -l " .. esc(file) end,
    sh = function() return "bash " .. esc(file) end,
  }
  local f = by_ft[ft]
  return f and f() or nil
end

local term
function M.run(opts)
  opts = opts or {}
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    return vim.notify("Save the buffer first", vim.log.levels.WARN)
  end
  vim.cmd("silent! write")
  local cmd = M.command(file, vim.bo.filetype)
  if not cmd then
    return vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
  end
  local dir = vim.fn.fnamemodify(file, ":h")
  if opts.input then
    local input = dir .. "/input.txt"
    if vim.fn.filereadable(input) == 0 then
      return vim.notify("input.txt not found in " .. dir, vim.log.levels.WARN)
    end
    -- redirect stdin for the run step (the part after the last &&)
    local pre, run = cmd:match("^(.*&& )(.-)$")
    cmd = pre and (pre .. run .. " < input.txt") or (cmd .. " < input.txt")
  end
  if term and term:valid() then
    term:close()
  end
  term = Snacks.terminal.open(cmd, {
    cwd = dir,
    auto_close = false,
    win = { position = "bottom", height = 0.35 },
  })
end

--- Compile the current C/C++ file with debug info, return the binary path (used by nvim-dap).
function M.build_debug()
  local file = vim.api.nvim_buf_get_name(0)
  local out = vim.fn.fnamemodify(file, ":r")
  local compiler = vim.bo.filetype == "c" and M.cc() or M.cxx()
  local std = vim.bo.filetype == "c" and "-std=c17" or "-std=c++20"
  vim.cmd("silent! write")
  local res = vim.system({ compiler, std, "-g", "-O0", "-DLOCAL", "-o", out, file }):wait()
  if res.code ~= 0 then
    vim.notify(res.stderr, vim.log.levels.ERROR, { title = "Build failed" })
    return nil
  end
  return out
end

return M
