-- Matugen generated catppuccin overrides for nvim
local palette = {
  bg = "#ebeef1",
  fg = "#181c1f",
  primary = "#006688",
  secondary = "#466272",
  tertiary = "#794d8c",
  error = "#ba1a1a",
}

local function hex_highlight(name, bg, fg, opts)
  local cmd = "highlight " .. name
  if bg then cmd = cmd .. " guibg=" .. bg end
  if fg then cmd = cmd .. " guifg=" .. fg end
  if opts then cmd = cmd .. " " .. opts end
  vim.cmd(cmd)
end

-- make catppuccin recolor when changing palette (source this file after matugen)
vim.cmd("colorscheme catppuccin")
hex_highlight("Normal", nil, palette.fg)
hex_highlight("FloatBorder", palette.tertiary, palette.fg, "gui=bold")
hex_highlight("TelescopeBorder", palette.tertiary, nil, "gui=bold")
