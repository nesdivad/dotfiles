-- List Roslyn versions: './dotnet/list-roslyn-versions.sh'
-- Install Roslyn: './dotnet/install.sh'

vim.pack.add({
  {
    src = "https://github.com/seblyng/roslyn.nvim",
    version = "main",
  },
})

require("roslyn").setup({
  filewatching = "auto",
})
