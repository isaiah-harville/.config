return {
  {
    'AlexvZyl/nordic.nvim',
    name = "nordic",
    lazy = false,
    priority = 100,
    config = function()
        require('nordic').setup({
            transparent = { bg = true, float = true},
        })
        vim.cmd.colorscheme("nordic")
    end,
  },
}
