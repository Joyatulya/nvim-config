local tsgo_config = {
  settings = {
    typescript = {
      diagnosticsDelay = 100,
      diagnostics = true,
      autoFixOnSave = true,
      inlayHints = {
        enabled = true,
        parameterNames = true,
        parameterNamesSuppressWhenArgumentMatchesName = true,
        variableTypes = false,
        variableTypesSuppressWhenTypeMatchesName = true,
        propertyDeclarationTypes = false,
        functionLikeReturnTypes = false,
        enumMemberValues = false,
      },
      preferences = {
        quotePreference = "single",
        importModuleSpecifierPreference = "shortest",
        useAliasForObjectDestructuring = true,
      },
      implicitProjectConfig = {
        checkJs = false,
        allowJs = true,
      },
    },
  },
}

local copilot_config = {
  enabled = true,
}

return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    -- Disable all TypeScript servers except tsgo
    opts.servers.tsserver = { enabled = false }
    opts.servers.ts_ls = { enabled = false }
    opts.servers.vtsls = { enabled = false }
    opts.servers.tsgo = tsgo_config
    opts.servers.copilot = copilot_config

    opts.setup = opts.setup or {}
  end,
}
