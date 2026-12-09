return {
	"kawre/leetcode.nvim",
	build = ":TSUpdate html",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-telescope/telescope.nvim",
		"hrsh7th/nvim-cmp",
		{ "nvim-treesitter/nvim-treesitter", branch = "main" },
	},

	opts = {
		lang = "python3",
		cn = {
			enabled = false,
		},
	},

	config = function(_, opts)
		require("leetcode").setup(opts)

		-- Only define mappings if :Leet exists
		if package.loaded["leetcode"] then
			vim.keymap.set("n", "<leader>lr", "<cmd>Leet run<CR>", {
				desc = "LeetCode Run",
			})

			vim.keymap.set("n", "<leader>ls", "<cmd>Leet submit<CR>", {
				desc = "LeetCode Submit",
			})

			vim.keymap.set("n", "<leader>d", "<cmd>Leet desc<CR>", {
				desc = "LeetCode Toggle Description",
			})

			vim.keymap.set("n", "<leader>lc", "<cmd>Leet console<CR>", {
				desc = "LeetCode Toggle Console",
			})

			local leetcode_dir = vim.fn.expand("~/.local/share/nvim/leetcode/")

			vim.keymap.set("n", "<leader>tl", function()
				local testcase = require("leetcode.utils").curr_question().console.testcase:content()
				local lines = vim.split(testcase, "\n")
				vim.fn.writefile(lines, vim.fn.expand("~/.local/share/nvim/leetcode/test.txt"))
				vim.notify("Wrote test.txt from leetcode")
			end)

			vim.keymap.set("n", "<leader>la", function()
				local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
				vim.fn.writefile(lines, leetcode_dir .. "ans.txt")
				vim.notify("Wrote ans.txt")
			end, { buffer = true })
		end
	end,
}
