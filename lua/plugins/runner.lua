return {
  {
    "stevearc/overseer.nvim",
    cmd = { "OverseerRun", "OverseerToggle", "OverseerOpen" },
    config = function()
      require("overseer").setup({
        task_list = {
          direction = "bottom",
          min_height = 25,
        },
      })

      vim.keymap.set("n", "<leader>rr", "<cmd>OverseerRun<CR>", { desc = "Run task" })
      vim.keymap.set("n", "<leader>rt", "<cmd>OverseerToggle<CR>", { desc = "Toggle task list" })
    end,
  },
}
