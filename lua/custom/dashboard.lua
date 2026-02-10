return {
  setup = function()
    local logo = [[
███╗   ███╗██╗  ██╗██████╗ ███████╗███████╗██████╗  ██████╗    
████╗ ████║██║  ██║╚════██╗██╔════╝╚════██║██╔══██╗██╔═████╗   
██╔████╔██║███████║ █████╔╝███████╗    ██╔╝██████╔╝██║██╔██║   
██║╚██╔╝██║╚════██║ ╚═══██╗╚════██║   ██╔╝ ██╔══██╗████╔╝██║   
██║ ╚═╝ ██║     ██║██████╔╝███████║   ██║  ██║  ██║╚██████╔╝██╗
╚═╝     ╚═╝     ╚═╝╚═════╝ ╚══════╝   ╚═╝  ╚═╝  ╚═╝ ╚═════╝ ╚═╝
    ]]

    require("dashboard").setup({
      theme = "hyper",
      hide = {
        statusline = false,    -- показывать строку статуса
        tabline = false,       -- показывать таблайн
        winbar = false,        -- показывать винбар
      },
      config = {
        header = vim.split(logo, "\n"),
        center = {},
        footer = {},
        packages = { enable = false },
        mru = { enable = false },
        project = { enable = false },
        week_header = { enable = false },
      },
    })
    
    -- Установите цвет через autocommand
    vim.api.nvim_create_autocmd("ColorScheme", {
      pattern = "*",
      callback = function()
        vim.cmd("highlight DashboardHeader guifg=#bb9af7")
      end,
    })
    
    -- Применить сразу
    vim.cmd("highlight DashboardHeader guifg=#bb9af7")
  end
}
