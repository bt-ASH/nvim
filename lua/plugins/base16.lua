-- 2026-12-09: 字体高亮改用 AstroNvim 官方主题 astrotheme
-- （参考模板: ~/Downloads/github/AstroNvim/lua/astronvim/plugins/_astrotheme.lua）
-- 原先这里通过 matugen.setup() 应用 Noctalia 的 base16 调色板作为语法配色，
-- 现改为 astrotheme；matugen.lua 仅保留 M.status 供 astroui 状态栏取色，
-- 其 SIGUSR1 重载行为由 vim.g.__use_astrotheme 开关屏蔽（见 lua/matugen.lua）。
return {
  "AstroNvim/astrotheme",
  lazy = false,
  priority = 1000,
  opts = {
    plugins = { ["dashboard-nvim"] = true },
  },
  config = function(_, opts)
    vim.g.__use_astrotheme = true -- 屏蔽 matugen 的 base16/telescope 配色应用
    require("astrotheme").setup(opts)
    vim.cmd.colorscheme "astrotheme"
  end,
}
