local function show_macro_recording()
	local recording_register = vim.fn.reg_recording()
	if recording_register == "" then
		return ""
	else
		return "recording @" .. recording_register
	end
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			component_separators = { left = "", right = "" },
			section_separators = { left = "", right = "" },
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "diagnostics" },
			lualine_c = { "filename", "%S" },
			lualine_x = {
				{ "macro-recording", fmt = show_macro_recording, color = "WarningMsg" },
			},
			lualine_y = { "searchcount", "filetype" },
			lualine_z = { "location" },
		},
	},
	init = function()
		local lualine = require("lualine")
		local function refresh()
			lualine.refresh({
				place = { "statusline" },
			})
		end
		-- when starting/ending macro recording, immediately refresh the statusline
		vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, { callback = refresh })
	end,
}
