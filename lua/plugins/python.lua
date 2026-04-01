return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          settings = {
            basedpyright = {
              -- Using Ruff for import sorting
              disableOrganizeImports = true,
            },
            python = {
              analysis = {
                -- Disable specific diagnostics that Ruff already provides
                -- This prevents duplicate "Unused variable" / "Unused import" hints
                reportUnusedVariable = "none",
                reportUnusedImport = "none",
                reportUnusedClass = "none",
                reportUnusedFunction = "none",
                -- You can add more here if you see other duplicates
              },
            },
          },
        },
      },
    },
  },
}
