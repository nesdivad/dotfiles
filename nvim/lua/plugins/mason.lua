vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig", version = "v2.14.0" },
    { src = "https://github.com/mason-org/mason.nvim" }
})

require("mason").setup({
    registries = {
        "github:mason-org/mason-registry"
    }
})
