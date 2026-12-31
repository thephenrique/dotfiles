local function colorbuddy()
	local _colorbuddy = require("colorbuddy")

	vim.cmd.colorscheme("gruvbuddy")

	local Group = _colorbuddy.Group
	local Color = _colorbuddy.Color
	local colors = _colorbuddy.colors

	-- Perfection.
	Color.new("darkBlue", "#324c5d")
	Group.new("Visual", nil, colors.darkBlue)
end

local function zenburn()
	vim.cmd.colorscheme("zenburn")

	-- Good.
	vim.api.nvim_set_hl(0, "NeogitDiffAddHighlight", { bg = "#3d5a3d", fg = "#ffffff" })
	vim.api.nvim_set_hl(0, "NeogitDiffDeleteHighlight", { bg = "#3a2b2b", fg = "#ffffff" })
	vim.api.nvim_set_hl(0, "NeogitDiffAddInline", { bg = "#7f9f7f", fg = "#ffffff" })
	vim.api.nvim_set_hl(0, "NeogitDiffDeleteInline", { bg = "#bc6c6c", fg = "#ffffff" })
	vim.api.nvim_set_hl(0, "NeogitDiffAddCursor", { bg = "#2f4f2f", fg = "#ffffff" })
	vim.api.nvim_set_hl(0, "NeogitDiffDeleteCursor", { bg = "#4f2f2f", fg = "#ffffff" })

	-- Fix Neovim multicursor colors.
	vim.api.nvim_set_hl(0, "MCursor", { fg = "#9370db", bg = "#0d0d0d", reverse = true })
end

local colorschemes = {
	colorbuddy = colorbuddy,
	zenburn = zenburn,
}

colorschemes.zenburn()
