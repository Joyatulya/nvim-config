### Configure TypeScript LSP with Custom Setup (typescript.nvim)

Source: <https://www.lazyvim.org/configuration/examples>

This example shows a more advanced LSP configuration for TypeScript, using `typescript.nvim` instead of the default `lspconfig` setup. It includes custom keymaps and a specific server setup function.

```lua
-- add tsserver and setup with typescript.nvim instead of lspconfig
{
  "neovim/nvim-lspconfig",
  dependencies = {
    "jose-elias-alvarez/typescript.nvim",
    init = function()
      require("lazyvim.util").lsp.on_attach(function(_, buffer)
        -- stylua: ignore
        vim.keymap.set( "n", "<leader>co", "TypescriptOrganizeImports", { buffer = buffer, desc = "Organize Imports" })
        vim.keymap.set("n", "<leader>cR", "TypescriptRenameFile", { desc = "Rename File", buffer = buffer })
      end)
    end,
  },
  ---@class PluginLspOpts
  opts = {
    ---@type lspconfig.options
    servers = {
      -- tsserver will be automatically installed with mason and loaded with lspconfig
      tsserver = {}, 
    },
    -- you can do any additional lsp server setup here
    -- return true if you don't want this server to be setup with lspconfig
    ---@type table<string, fun(server:string, opts:_.lspconfig.options):boolean?>
    setup = {
      -- example to setup with typescript.nvim
      tsserver = function(_, opts)
        require("typescript").setup({ server = opts })
        return true
      end,
      -- Specify * to use this function as a fallback for any server
      -- ["*"] = function(server, opts) end,
    },
  },
}
```

--------------------------------

### Basic Supermaven-nvim Plugin Setup

Source: <https://www.lazyvim.org/extras/ai/supermaven>

A minimal configuration to include the supermaven-nvim plugin. This setup assumes default options are sufficient or will be configured elsewhere.

```lua
opts = nil
```

```lua
{ "supermaven-nvim" }
```

--------------------------------

### Install Development Tools with mason.nvim in LazyVim

Source: <https://www.lazyvim.org/configuration/examples>

This example demonstrates how to use mason.nvim to ensure specific development tools like stylua, shellcheck, shfmt, and flake8 are installed. It configures the 'ensure_installed' option within the mason.nvim plugin.

```lua
-- add any tools you want to have installed below
{
  "williamboman/mason.nvim",
  opts = {
    ensure_installed = {
      "stylua",
      "shellcheck",
      "shfmt",
      "flake8",
    },
  },
}
```

--------------------------------

### Setup dial.nvim plugin keybindings

Source: <https://www.lazyvim.org/extras/editor/dial>

Configures the plugin installation and keybindings for incrementing and decrementing values in normal and visual modes.

```lua
{
  "monaqa/dial.nvim",
  recommended = true,
  desc = "Increment and decrement numbers, dates, and more",
  keys = {
    { "<C-a>", function() return M.dial(true) end, expr = true, desc = "Increment", mode = {"n", "v"} },
    { "<C-x>", function() return M.dial(false) end, expr = true, desc = "Decrement", mode = {"n", "v"} },
    { "g<C-a>", function() return M.dial(true, true) end, expr = true, desc = "Increment", mode = {"n", "x"} },
    { "g<C-x>", function() return M.dial(false, true) end, expr = true, desc = "Decrement", mode = {"n", "x"} },
  }
}
```

--------------------------------

### Setup mason-nvim-dap.nvim Plugin in LazyVim

Source: <https://www.lazyvim.org/extras/dap/core>

This configuration block sets up the `mason-nvim-dap.nvim` plugin within a LazyVim project. It specifies dependencies, commands, and merges the provided `opts` for automatic debugger installation and configuration. The plugin is loaded when `nvim-dap` is loaded.

```lua
{
  "jay-babu/mason-nvim-dap.nvim",
  dependencies = "mason.nvim",
  cmd = { "DapInstall", "DapUninstall" },
  opts = {
    -- Makes a best effort to setup the various debuggers with
    -- reasonable debug configurations
    automatic_installation = true,

    -- You can provide additional configuration to the handlers,
    -- see mason-nvim-dap README for more information
    handlers = {},

    -- You'll need to check that you have the required things installed
    -- online, please don't ask me how to install them :)
    ensure_installed = {
      -- Update this to ensure that you have the debuggers for the langs you want
    },
  },
  -- mason-nvim-dap is loaded when nvim-dap loads
  config = function() end,
}
```

--------------------------------

### Install and Configure CopilotChat.nvim Plugin

Source: <https://www.lazyvim.org/extras/ai/copilot-chat>

Installs the CopilotChat.nvim plugin, sets its branch to 'main', defines the command to trigger it, and configures its options and keybindings. It also includes an autocommand to disable line numbers for CopilotChat buffers.

```lua
{  
  "CopilotC-Nvim/CopilotChat.nvim",  
  branch = "main",  
  cmd = "CopilotChat",  
  opts = function()  
    local user = vim.env.USER or "User"  
    user = user:sub(1, 1):upper() .. user:sub(2)  
    return {  
      auto_insert_mode = true,  
      headers = {  
        user = "  " .. user .. " ",  
        assistant = "  Copilot ",  
        tool = "󰊳  Tool ",  
      },  
      window = {  
        width = 0.4,  
      },  
    }  
  end,  
  keys = {  
    { "<c-s>", "<CR>", ft = "copilot-chat", desc = "Submit Prompt", remap = true },  
    { "<leader>a", "", desc = "+ai", mode = { "n", "x" } },  
    {  
      "<leader>aa",  
      function()  
        return require("CopilotChat").toggle()  
      end,  
      desc = "Toggle (CopilotChat)",  
      mode = { "n", "x" },  
    },  
    {  
      "<leader>ax",  
      function()  
        return require("CopilotChat").reset()  
      end,  
      desc = "Clear (CopilotChat)",  
      mode = { "n", "x" },  
    },  
    {  
      "<leader>aq",  
      function()  
        vim.ui.input({  
          prompt = "Quick Chat: ",  
        }, function(input)  
          if input ~= "" then  
            require("CopilotChat").ask(input)  
          end  
        end)  
      end,  
      desc = "Quick Chat (CopilotChat)",  
      mode = { "n", "x" },  
    },  
    {  
      "<leader>ap",  
      function()  
        require("CopilotChat").select_prompt()  
      end,  
      desc = "Prompt Actions (CopilotChat)",  
      mode = { "n", "x" },  
    },  
  },  
  config = function(_, opts)  
    local chat = require("CopilotChat")  
  
    vim.api.nvim_create_autocmd("BufEnter", {  
      pattern = "copilot-chat",  
      callback = function()  
        vim.opt_local.relativenumber = false  
        vim.opt_local.number = false  
      end,  
    })  
  
    chat.setup(opts)  
  end,  
}  

```

--------------------------------

### Install Go Tools with mason.nvim

Source: <https://www.lazyvim.org/extras/lang/go>

Configures mason.nvim to ensure specific Go development tools are installed. This includes formatters and linters.

```lua
opts = { ensure_installed = { "goimports", "gofumpt" } }
```

```lua
{ "mason-org/mason.nvim", opts = { ensure_installed = { "goimports", "gofumpt" } } }
```

```lua
opts = { ensure_installed = { "gomodifytags", "impl" } }
```

```lua
{ "mason-org/mason.nvim", opts = { ensure_installed = { "gomodifytags", "impl" } } }
```

```lua
opts = { ensure_installed = { "golangci-lint" } }
```

```lua
{ "mason-org/mason.nvim", opts = { ensure_installed = { "golangci-lint" } } }
```

```lua
opts = { ensure_installed = { "delve" } }
```

```lua
{ "mason-org/mason.nvim", opts = { ensure_installed = { "delve" } } }
```

--------------------------------

### Configure markdown-preview.nvim

Source: <https://www.lazyvim.org/extras/lang/markdown>

Provides the setup for markdown-preview.nvim, including command registration, build hooks, and keybindings.

```lua
opts = {}
```

```lua
{
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  build = function()
    require("lazy").load({ plugins = { "markdown-preview.nvim" } })
    vim.fn["mkdp#util#install"]()
  end,
  keys = {
    {
      "<leader>cp",
      ft = "markdown",
      "<cmd>MarkdownPreviewToggle<cr>",
      desc = "Markdown Preview",
    },
  },
  config = function()
    vim.cmd([[do FileType]])
  end,
}
```

--------------------------------

### Initialize nvim-lspconfig plugin

Source: <https://www.lazyvim.org/extras/lang/typescript/vtsls>

Provides the standard lazy.nvim specification for installing and initializing the nvim-lspconfig plugin.

```lua
{
  "neovim/nvim-lspconfig",
  opts = {},
}
```

--------------------------------

### Setup nvim-lspconfig for JSON Language Server

Source: <https://www.lazyvim.org/extras/lang/json>

This configuration sets up nvim-lspconfig to correctly manage language servers. It specifically configures the 'jsonls' server, ensuring Mason installs it and enabling lazy-loading of SchemaStore.nvim for schema integration. It also enables JSON formatting and validation.

```lua
opts = {
  -- make sure mason installs the server
  servers = {
    jsonls = {
      -- lazy-load schemastore when needed
      before_init = function(_, new_config)
        new_config.settings.json.schemas = new_config.settings.json.schemas or {}
        vim.list_extend(new_config.settings.json.schemas, require("schemastore").json.schemas())
      end,
      settings = {
        json = {
          format = {
            enable = true,
          },
          validate = { enable = true },
        },
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    -- make sure mason installs the server
    servers = {
      jsonls = {
        -- lazy-load schemastore when needed
        before_init = function(_, new_config)
          new_config.settings.json.schemas = new_config.settings.json.schemas or {}
          vim.list_extend(new_config.settings.json.schemas, require("schemastore").json.schemas())
        end,
        settings = {
          json = {
            format = {
              enable = true,
            },
            validate = { enable = true },
          },
        },
      },
    },
  },
}
```

--------------------------------

### Install GitUI with mason.nvim

Source: <https://www.lazyvim.org/extras/util/gitui>

This snippet configures mason.nvim to ensure the GitUI tool is installed. It's a simple option setting for the plugin.

```lua
opts = { ensure_installed = { "gitui" } }
```

--------------------------------

### Configure Mason.nvim ensure_installed options

Source: <https://www.lazyvim.org/plugins/lsp>

A basic configuration snippet to define the list of tools that mason.nvim should ensure are installed on the system.

```lua
opts = {  
  ensure_installed = {  
    "stylua",  
    "shfmt",  
  },  
}
```

--------------------------------

### Configure nvim-lspconfig for JDTLS

Source: <https://www.lazyvim.org/extras/lang/java>

Sets up the JDTLS language server via mason and prevents duplicate server initialization by configuring the setup function.

```lua
opts = {
  servers = {
    jdtls = {},
  },
  setup = {
    jdtls = function()
      return true
    end,
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      jdtls = {},
    },
    setup = {
      jdtls = function()
        return true
      end,
    },
  },
}
```

--------------------------------

### Install Oxc Tools with mason.nvim

Source: <https://www.lazyvim.org/extras/lang/typescript/oxc>

Ensures that the oxfmt formatter is installed automatically via mason.nvim. This is a prerequisite for using oxfmt within the editor.

```lua
opts = { ensure_installed = { "oxfmt" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "oxfmt" } },
}
```

--------------------------------

### Basic nvim-lspconfig Setup (Lua)

Source: <https://www.lazyvim.org/extras/lang/typescript/tsgo>

This snippet demonstrates a minimal configuration for nvim-lspconfig, setting up the plugin with empty options. This serves as a base for further customization or for enabling plugins without specific configurations.

```lua
opts = {}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {},
}
```

--------------------------------

### Install cmp-nvim-lsp, cmp-buffer, and cmp-path

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua table defines the installation of three core completion plugins for Neovim: cmp-nvim-lsp for language server completions, cmp-buffer for buffer-local completions, and cmp-path for file path completions. These are typically used together with nvim-cmp.

```lua
{
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
}
```

--------------------------------

### Install Prettier with mason.nvim

Source: <https://www.lazyvim.org/extras/formatting/prettier>

This configuration snippet ensures that the 'prettier' formatter is installed via the mason.nvim package manager. It's a straightforward way to manage external tools within Neovim.

```lua
opts = { ensure_installed = { "prettier" } }  

```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "prettier" } },
}

```

--------------------------------

### Configure nvim-treesitter for Dotnet

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Sets up nvim-treesitter to ensure C# and F# parsers are installed for syntax highlighting.

```lua
opts = { ensure_installed = { "c_sharp", "fsharp" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "c_sharp", "fsharp" } },
}
```

--------------------------------

### Configure mason.nvim to ensure codelldb installation

Source: <https://www.lazyvim.org/extras/lang/rust>

This snippet configures the mason.nvim plugin to ensure that 'codelldb' is installed. It also conditionally installs 'bacon' if the 'diagnostics' variable is set to 'bacon-ls'. This is useful for setting up debugging tools.

```lua
opts = function(_, opts) 
  opts.ensure_installed = opts.ensure_installed or {}
  vim.list_extend(opts.ensure_installed, { "codelldb" })
  if diagnostics == "bacon-ls" then
    vim.list_extend(opts.ensure_installed, { "bacon" })
  end
end
```

```lua
{
  "mason-org/mason.nvim",
  optional = true,
  opts = function(_, opts)
    opts.ensure_installed = opts.ensure_installed or {}
    vim.list_extend(opts.ensure_installed, { "codelldb" })
    if diagnostics == "bacon-ls" then
      vim.list_extend(opts.ensure_installed, { "bacon" })
    end
  end,
}
```

--------------------------------

### Setup nvim-lspconfig for Solidity Language Server

Source: <https://www.lazyvim.org/extras/lang/solidity>

This snippet sets up the nvim-lspconfig plugin to integrate the Solidity Language Server (solidity_ls). This provides features like autocompletion, diagnostics, and go-to-definition.

```lua
opts = {
  servers = {
    solidity_ls = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      solidity_ls = {},
    },
  },
}
```

--------------------------------

### Add LSP Server Configuration (Pyright)

Source: <https://www.lazyvim.org/configuration/examples>

This snippet demonstrates how to add a new Language Server Protocol (LSP) server, `pyright`, to `nvim-lspconfig`. It leverages `mason` for installation and automatic loading.

```lua
-- add pyright to lspconfig
{
  "neovim/nvim-lspconfig",
  ---@class PluginLspOpts
  opts = {
    ---@type lspconfig.options
    servers = {
      -- pyright will be automatically installed with mason and loaded with lspconfig
      pyright = {}, 
    },
  },
}
```

--------------------------------

### Configure TokyoNight Colorscheme in LazyVim

Source: <https://www.lazyvim.org/plugins/colorscheme>

This example demonstrates how to configure the TokyoNight colorscheme for LazyVim. It includes setting specific options, such as the 'moon' style, for the TokyoNight plugin. Ensure the 'folke/tokyonight.nvim' plugin is installed.

```lua
opts = { style = "moon" }
```

```lua
{
  "folke/tokyonight.nvim",
  lazy = true,
  opts = { style = "moon" },
}
```

--------------------------------

### Configure telescope-fzf-native.nvim with build logic

Source: <https://www.lazyvim.org/extras/editor/telescope>

This snippet handles the installation and compilation of the fzf native extension for Telescope. It includes logic to detect the build environment and automatically rebuild the library if it is missing.

```lua
{
  "nvim-telescope/telescope-fzf-native.nvim",
  build = (build_cmd ~= "cmake") and "make"
    or "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
  enabled = build_cmd ~= nil,
  config = function(plugin)
    LazyVim.on_load("telescope.nvim", function()
      local ok, err = pcall(require("telescope").load_extension, "fzf")
      if not ok then
        local lib = plugin.dir .. "/build/libfzf." .. (LazyVim.is_win() and "dll" or "so")
        if not vim.uv.fs_stat(lib) then
          LazyVim.warn("`telescope-fzf-native.nvim` not built. Rebuilding...")
          require("lazy").build({ plugins = { plugin }, show = false }):wait(function()
            LazyVim.info("Rebuilding `telescope-fzf-native.nvim` done.\nPlease restart Neovim.")
          end)
        else
          LazyVim.error("Failed to load `telescope-fzf-native.nvim`:\n" .. err)
        end
      end
    end)
  end,
}
```

--------------------------------

### Configure nvim-treesitter for PHP

Source: <https://www.lazyvim.org/extras/lang/php>

Ensures the 'php' parser is installed for nvim-treesitter, enabling syntax highlighting and code parsing for PHP files. This is part of the core treesitter setup.

```lua
opts = { ensure_installed = { "php" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "php" } },
}
```

--------------------------------

### Configure mason.nvim for CMake Tools

Source: <https://www.lazyvim.org/extras/lang/cmake>

Installs 'cmakelang' and 'cmakelint' via mason.nvim, providing language server and linting capabilities for CMake projects.

```lua
opts = { ensure_installed = { "cmakelang", "cmakelint" } }
```

```lua
{
  "mason.nvim",
  opts = { ensure_installed = { "cmakelang", "cmakelint" } },
}
```

--------------------------------

### Configure mason.nvim for Ruby Tools

Source: <https://www.lazyvim.org/extras/lang/ruby>

Ensures that Ruby-specific formatting and linting tools are installed via Mason.

```lua
opts = { ensure_installed = { "erb-formatter", "erb-lint" } }

{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "erb-formatter", "erb-lint" } },
}
```

--------------------------------

### Install cmp_luasnip

Source: <https://www.lazyvim.org/extras/coding/luasnip>

Installs the 'cmp_luasnip' plugin, which serves as a bridge between nvim-cmp and LuaSnip, enabling snippet completion.

```lua
{ "saadparwaiz1/cmp_luasnip" }
```

--------------------------------

### Install js-debug-adapter with mason.nvim

Source: <https://www.lazyvim.org/extras/lang/typescript>

Ensures that the `js-debug-adapter` is installed using the `mason.nvim` package manager. This is crucial for debugging JavaScript and TypeScript applications within Neovim.

```lua
opts = function(_, opts)  
  opts.ensure_installed = opts.ensure_installed or {}  
  table.insert(opts.ensure_installed, "js-debug-adapter")  
end  
```

```lua
{
  "mason-org/mason.nvim",
  opts = function(_, opts)  
    opts.ensure_installed = opts.ensure_installed or {}  
    table.insert(opts.ensure_installed, "js-debug-adapter")  
  end,
}
```

--------------------------------

### Configure mason-nvim-dap.nvim Options

Source: <https://www.lazyvim.org/extras/dap/core>

This Lua code snippet defines the `opts` table for configuring mason-nvim-dap.nvim. It includes options for automatic debugger installation and custom handlers. Ensure you have the necessary debuggers installed separately.

```lua
opts = {
  -- Makes a best effort to setup the various debuggers with
  -- reasonable debug configurations
  automatic_installation = true,

  -- You can provide additional configuration to the handlers,
  -- see mason-nvim-dap README for more information
  handlers = {},

  -- You'll need to check that you have the required things installed
  -- online, please don't ask me how to install them :)
  ensure_installed = {
    -- Update this to ensure that you have the debuggers for the langs you want
  },
}
```

--------------------------------

### Configure nvim-dap for C/C++ with codelldb

Source: <https://www.lazyvim.org/extras/lang/clangd>

This snippet defines the nvim-dap adapter for codelldb and sets up launch and attach configurations for C and C++ files. It requires nvim-dap to be installed and provides a user prompt for selecting executable paths.

```lua
opts = function()  
  local dap = require("dap")  
  if not dap.adapters["codelldb"] then  
    require("dap").adapters["codelldb"] = {  
      type = "server",  
      host = "localhost",  
      port = "${port}",  
      executable = {  
        command = "codelldb",  
        args = {  
          "--port",  
          "${port}",  
        },  
      },  
    }  
  end  
  for _, lang in ipairs({ "c", "cpp" }) do  
    dap.configurations[lang] = {  
      {  
        type = "codelldb",  
        request = "launch",  
        name = "Launch file",  
        program = function()  
          return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")  
        end,  
        cwd = "${workspaceFolder}",  
      },  
      {  
        type = "codelldb",  
        request = "attach",  
        name = "Attach to process",  
        pid = require("dap.utils").pick_process,  
        cwd = "${workspaceFolder}",  
      },  
    }  
  end  
end
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  dependencies = {
    "mason-org/mason.nvim",
    optional = true,
    opts = { ensure_installed = { "codelldb" } },
  },
  opts = function() ... end
}
```

--------------------------------

### Configure nvim-treesitter-textobjects for Navigation

Source: <https://www.lazyvim.org/plugins/treesitter>

Sets up nvim-treesitter-textobjects to enable advanced text object navigation. It configures keymaps for moving between functions, classes, and parameters, and integrates with LazyVim's setup and autocommand system. This requires the nvim-treesitter plugin to be installed and updated.

```lua
LazyVim.set_default("foldexpr", "v:lua.LazyVim.treesitter.foldexpr()")

opts = {
  move = {
    enable = true,
    set_jumps = true, -- whether to set jumps in the jumplist
    -- LazyVim extention to create buffer-local keymaps
    keys = {
      goto_next_start = { [\"]f\"] = "@function.outer", [\"]c\"] = "@class.outer", [\"]a\"] = "@parameter.inner" },
      goto_next_end = { [\"]F\"] = "@function.outer", [\"]C\"] = "@class.outer", [\"]A\"] = "@parameter.inner" },
      goto_previous_start = { [\'f\'] = "@function.outer", [\'c\'] = "@class.outer", [\'a\'] = "@parameter.inner" },
      goto_previous_end = { [\'F\'] = "@function.outer", [\'C\'] = "@class.outer", [\'A\'] = "@parameter.inner" },
    },
  },
}

{
  "nvim-treesitter/nvim-treesitter-textobjects",
  branch = "main",
  event = "VeryLazy",
  opts = {
    move = {
      enable = true,
      set_jumps = true, -- whether to set jumps in the jumplist
      -- LazyVim extention to create buffer-local keymaps
      keys = {
        goto_next_start = { [\"]f\"] = "@function.outer", [\"]c\"] = "@class.outer", [\"]a\"] = "@parameter.inner" },
        goto_next_end = { [\"]F\"] = "@function.outer", [\"]C\"] = "@class.outer", [\"]A\"] = "@parameter.inner" },
        goto_previous_start = { [\'f\'] = "@function.outer", [\'c\'] = "@class.outer", [\'a\'] = "@parameter.inner" },
        goto_previous_end = { [\'F\'] = "@function.outer", [\'C\'] = "@class.outer", [\'A\'] = "@parameter.inner" },
      },
    },
  },
  config = function(_, opts)
    local TS = require("nvim-treesitter-textobjects")
    if not TS.setup then
      LazyVim.error("Please use `:Lazy` and update `nvim-treesitter`")
      return
    end
    TS.setup(opts)

    local function attach(buf)
      local ft = vim.bo[buf].filetype
      if not (vim.tbl_get(opts, "move", "enable") and LazyVim.treesitter.have(ft, "textobjects")) then
        return
      end
      --@type table<string, table<string, string>>
      local moves = vim.tbl_get(opts, "move", "keys") or {}

      for method, keymaps in pairs(moves) do
        for key, query in pairs(keymaps) do
          local queries = type(query) == "table" and query or { query }
          local parts = {}
          for _, q in ipairs(queries) do
            local part = q:gsub("@", ""):gsub("%..*", "")
            part = part:sub(1, 1):upper() .. part:sub(2)
            table.insert(parts, part)
          end
          local desc = table.concat(parts, " or ")
          desc = (key:sub(1, 1) == "[" and "Prev " or "Next ") .. desc
          desc = desc .. (key:sub(2, 2) == key:sub(2, 2):upper() and " End" or " Start")
          vim.keymap.set({ "n", "x", "o" }, key, function()
            if vim.wo.diff and key:find("[cC]") then
              return vim.cmd("normal! " .. key)
            end
            require("nvim-treesitter-textobjects.move")[method](query, "textobjects")
          end, {
            buffer = buf,
            desc = desc,
            silent = true,
          })
        end
      end
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("lazyvim_treesitter_textobjects", { clear = true }),
      callback = function(ev)
        attach(ev.buf)
      end,
    })
    vim.tbl_map(attach, vim.api.nvim_list_bufs())
  end,
}
```

--------------------------------

### Basic cmp-tabnine Plugin Setup

Source: <https://www.lazyvim.org/extras/ai/tabnine>

A minimal configuration to include the cmp-tabnine plugin. This snippet assumes default options are sufficient and focuses on simply adding the plugin to the LazyVim configuration.

```lua
opts = nil
```

```lua
{ "tzachar/cmp-tabnine" }
```

--------------------------------

### Full Mason.nvim LazyVim integration

Source: <https://www.lazyvim.org/plugins/lsp>

A comprehensive configuration block for LazyVim that includes lazy-loading, keybindings, and an automated installation hook that triggers FileType events after package installation.

```lua
{
  "mason-org/mason.nvim",
  cmd = "Mason",
  keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
  build = ":MasonUpdate",
  opts_extend = { "ensure_installed" },
  opts = {
    ensure_installed = {
      "stylua",
      "shfmt",
    },
  },
  config = function(_, opts)
    require("mason").setup(opts)
    local mr = require("mason-registry")
    mr:on("package:install:success", function()
      vim.defer_fn(function()
        require("lazy.core.handler.event").trigger({
          event = "FileType",
          buf = vim.api.nvim_get_current_buf(),
        })
      end, 100)
    end)

    mr.refresh(function()
      for _, tool in ipairs(opts.ensure_installed) do
        local p = mr.get_package(tool)
        if not p:is_installed() then
          p:install()
        end
      end
    end)
  end,
}
```

--------------------------------

### Configure nvim-treesitter for JSON5 Support

Source: <https://www.lazyvim.org/extras/lang/json>

This snippet configures the nvim-treesitter plugin to ensure the 'json5' parser is installed. It's a common setup for enabling syntax highlighting and parsing for JSON5 files within Neovim.

```lua
opts = { ensure_installed = { "json5" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "json5" } },
}
```

--------------------------------

### Configure Filetype Icons with mini.icons

Source: <https://www.lazyvim.org/extras/lang/go>

Customizes filetype icons using the mini.icons plugin. This example defines specific icons for '.go-version' files and 'gotmpl' filetypes.

```lua
opts = {
  file = {
    [".go-version"] = { glyph = "", hl = "MiniIconsBlue" },
  },
  filetype = {
    gotmpl = { glyph = "󰟓", hl = "MiniIconsGrey" },
  },
}
```

```lua
{ "nvim-mini/mini.icons", opts = {
    file = {
      [".go-version"] = { glyph = "", hl = "MiniIconsBlue" },
    },
    filetype = {
      gotmpl = { glyph = "󰟓", hl = "MiniIconsGrey" },
    },
} }
```

--------------------------------

### Install and Configure LuaSnip with Friendly Snippets

Source: <https://www.lazyvim.org/extras/coding/luasnip>

Installs the LuaSnip plugin and its dependency 'friendly-snippets'. It configures LuaSnip to load snippets from VSCode format and sets specific options. The build step is conditional for Windows.

```lua
{
  "L3MON4D3/LuaSnip",
  lazy = true,
  build = (not LazyVim.is_win())
      and "echo 'NOTE: jsregexp is optional, so not a big deal if it fails to build'; make install_jsregexp"
    or nil,
  dependencies = {
    {
      "rafamadriz/friendly-snippets",
      config = function()
        require("luasnip.loaders.from_vscode").lazy_load()
        require("luasnip.loaders.from_vscode").lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })
      end,
    },
  },
  opts = {
    history = true,
    delete_check_events = "TextChanged",
  },
}
```

--------------------------------

### Initialize mason.nvim with nil options

Source: <https://www.lazyvim.org/plugins/formatting>

This snippet shows how to initialize mason.nvim with default or nil options. It's a common starting point for plugin configuration in Neovim.

```lua
opts = nil
```

--------------------------------

### Configure mason.nvim for SQL Linters (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

This configuration snippet for mason.nvim ensures that the 'sqlfluff' linter is installed. Mason.nvim is a plugin manager for Neovim that helps install and manage linters and formatters.

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "sqlfluff" } },
}
```

--------------------------------

### Configure mini.starter with Custom Header and Items (Lua)

Source: <https://www.lazyvim.org/extras/ui/mini-starter>

This Lua code snippet demonstrates how to configure the mini.starter plugin. It includes a custom ASCII logo for the header, defines a helper function `new_section` to create starter items, and lists various items like 'Find file', 'New file', 'Restore session', etc., with their respective actions and categories. It also sets up content hooks for bullet points and alignment.

```lua
opts = function()
  local logo = table.concat({
    "            ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z",
    "            ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z    ",
    "            ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z       ",
    "            ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z         ",
    "            ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║           ",
    "            ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝           ",
  }, "\n")
  local pad = string.rep(" ", 22)
  local new_section = function(name, action, section)
    return { name = name, action = action, section = pad .. section }
  end
  
  local starter = require("mini.starter")
  --stylua: ignore
  local config = {
    evaluate_single = true,
    header = logo,
    items = {
      new_section("Find file",       LazyVim.pick(),                        "Telescope"),
      new_section("New file",        "ene | startinsert",                   "Built-in"),
      new_section("Recent files",    LazyVim.pick("oldfiles"),              "Telescope"),
      new_section("Find text",       LazyVim.pick("live_grep"),             "Telescope"),
      new_section("Config",          LazyVim.pick.config_files(),           "Config"),
      new_section("Restore session", [[lua require("persistence").load()]], "Session"),
      new_section("Lazy Extras",     "LazyExtras",                          "Config"),
      new_section("Lazy",            "Lazy",                                "Config"),
      new_section("Quit",            "qa",                                  "Built-in"),
    },
    content_hooks = {
      starter.gen_hook.adding_bullet(pad .. "░ ", false),
      starter.gen_hook.aligning("center", "center"),
    },
  }
  return config
end

```

```lua
{
  "nvim-mini/mini.starter",
  version = false, -- wait till new 0.7.0 release to put it back on semver
  event = "VimEnter",
  opts = function()
    local logo = table.concat({
      "            ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z",
      "            ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z    ",
      "            ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z       ",
      "            ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z         ",
      "            ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║           ",
      "            ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝           ",
    }, "\n")
    local pad = string.rep(" ", 22)
    local new_section = function(name, action, section)
      return { name = name, action = action, section = pad .. section }
    end

    local starter = require("mini.starter")
    --stylua: ignore
    local config = {
      evaluate_single = true,
      header = logo,
      items = {
        new_section("Find file",       LazyVim.pick(),                        "Telescope"),
        new_section("New file",        "ene | startinsert",                   "Built-in"),
        new_section("Recent files",    LazyVim.pick("oldfiles"),              "Telescope"),
        new_section("Find text",       LazyVim.pick("live_grep"),             "Telescope"),
        new_section("Config",          LazyVim.pick.config_files(),           "Config"),
        new_section("Restore session", [[lua require("persistence").load()]], "Session"),
        new_section("Lazy Extras",     "LazyExtras",                          "Config"),
        new_section("Lazy",            "Lazy",                                "Config"),
        new_section("Quit",            "qa",                                  "Built-in"),
      },
      content_hooks = {
        starter.gen_hook.adding_bullet(pad .. "░ ", false),
        starter.gen_hook.aligning("center", "center"),
      },
    }
    return config
  end,
  config = function(_, config)
    -- close Lazy and re-open when starter is ready
    if vim.o.filetype == "lazy" then
      vim.cmd.close()
      vim.api.nvim_create_autocmd("User", {
        pattern = "MiniStarterOpened",
        callback = function()
          require("lazy").show()
        end,
      })
    end

    local starter = require("mini.starter")
    starter.setup(config)

    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyVimStarted",
      callback = function(ev)
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
        local pad_footer = string.rep(" ", 8)
        starter.config.footer = pad_footer .. "⚡ Neovim loaded " .. stats.count .. " plugins in " .. ms .. "ms"
      end,
    })
  end,
}

```

--------------------------------

### Configure mason.nvim for Java Tools

Source: <https://www.lazyvim.org/extras/lang/java>

Installs essential Java development tools via mason, specifically the java-debug-adapter and java-test plugins.

```lua
opts = { ensure_installed = { "java-debug-adapter", "java-test" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "java-debug-adapter", "java-test" } },
}
```

--------------------------------

### Configure mason.nvim packages

Source: <https://www.lazyvim.org/extras/util/dot>

Sets the list of packages to be automatically installed by mason.nvim. This ensures required tools like shellcheck are available in the environment.

```lua
opts = { ensure_installed = { "shellcheck" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "shellcheck" } },
}
```

--------------------------------

### Add Projects Item to mini.starter (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

This configuration snippet integrates a 'Projects' item into the mini.starter plugin. It defines a new item with a name and an action that calls Snacks.picker.projects(). This item is then extended to the existing items list in mini.starter's configuration. This requires both mini.starter and snacks.nvim to be installed.

```lua
opts = function(_, opts) 
  local items = {
    {
      name = "Projects",
      action = [[lua Snacks.picker.projects()]],
      section = string.rep(" ", 22) .. "Telescope",
    },
  }
  vim.list_extend(opts.items, items)
end
```

```lua
{
  "nvim-mini/mini.starter",
  optional = true,
  opts = function(_, opts) 
    local items = {
      {
        name = "Projects",
        action = [[lua Snacks.picker.projects()]],
        section = string.rep(" ", 22) .. "Telescope",
      },
    }
    vim.list_extend(opts.items, items)
  end,
}
```

--------------------------------

### Configure gh.nvim Plugin with Keybindings

Source: <https://www.lazyvim.org/extras/util/gh>

This snippet demonstrates the configuration for the gh.nvim plugin, including setting up its options and defining extensive keybindings for various GitHub operations such as managing commits, issues, pull requests, and reviews. It also includes setup for litee.lib.

```lua
opts = {}

{
  "ldelossa/gh.nvim",
  opts = {},
  config = function(_, opts)
    require("litee.lib").setup()
    require("litee.gh").setup(opts)
  end,
  keys = {
    { "<leader>G", "", desc = "+Github" },
    { "<leader>Gc", "", desc = "+Commits" },
    { "<leader>Gcc", "<cmd>GHCloseCommit<cr>", desc = "Close" },
    { "<leader>Gce", "<cmd>GHExpandCommit<cr>", desc = "Expand" },
    { "<leader>Gco", "<cmd>GHOpenToCommit<cr>", desc = "Open To" },
    { "<leader>Gcp", "<cmd>GHPopOutCommit<cr>", desc = "Pop Out" },
    { "<leader>Gcz", "<cmd>GHCollapseCommit<cr>", desc = "Collapse" },
    { "<leader>Gi", "", desc = "+Issues" },
    { "<leader>Gip", "<cmd>GHPreviewIssue<cr>", desc = "Preview" },
    { "<leader>Gio", "<cmd>GHOpenIssue<cr>", desc = "Open" },
    { "<leader>Gl", "", desc = "+Litee" },
    { "<leader>Glt", "<cmd>LTPanel<cr>", desc = "Toggle Panel" },
    { "<leader>Gp", "", desc = "+Pull Request" },
    { "<leader>Gpc", "<cmd>GHClosePR<cr>", desc = "Close" },
    { "<leader>Gpd", "<cmd>GHPRDetails<cr>", desc = "Details" },
    { "<leader>Gpe", "<cmd>GHExpandPR<cr>", desc = "Expand" },
    { "<leader>Gpo", "<cmd>GHOpenPR<cr>", desc = "Open" },
    { "<leader>Gpp", "<cmd>GHPopOutPR<cr>", desc = "PopOut" },
    { "<leader>Gpr", "<cmd>GHRefreshPR<cr>", desc = "Refresh" },
    { "<leader>Gpt", "<cmd>GHOpenToPR<cr>", desc = "Open To" },
    { "<leader>Gpz", "<cmd>GHCollapsePR<cr>", desc = "Collapse" },
    { "<leader>Gr", "", desc = "+Review" },
    { "<leader>Grb", "<cmd>GHStartReview<cr>", desc = "Begin" },
    { "<leader>Grc", "<cmd>GHCloseReview<cr>", desc = "Close" },
    { "<leader>Grd", "<cmd>GHDeleteReview<cr>", desc = "Delete" },
    { "<leader>Gre", "<cmd>GHExpandReview<cr>", desc = "Expand" },
    { "<leader>Grs", "<cmd>GHSubmitReview<cr>", desc = "Submit" },
    { "<leader>Grz", "<cmd>GHCollapseReview<cr>", desc = "Collapse" },
    { "<leader>Gt", "", desc = "+Threads" },
    { "<leader>Gtc", "<cmd>GHCreateThread<cr>", desc = "Create" },
    { "<leader>Gtn", "<cmd>GHNextThread<cr>", desc = "Next" },
    { "<leader>Gtt", "<cmd>GHToggleThread<cr>", desc = "Toggle" },
  },
}
```

--------------------------------

### Configure nvim-lspconfig with Neoconf dependency

Source: <https://www.lazyvim.org/extras/lsp/neoconf>

Defines the nvim-lspconfig plugin specification with neoconf.nvim as a dependency. This setup ensures Neoconf is loaded via the Neoconf command.

```lua
{
  "neovim/nvim-lspconfig",
  dependencies = {
    {
      "folke/neoconf.nvim",
      cmd = "Neoconf",
      opts = {},
    },
  },
}
```

--------------------------------

### Neogen Configuration: Snippet Engine Detection (Lua)

Source: <https://www.lazyvim.org/extras/coding/neogen>

This Lua code snippet configures Neogen to automatically detect and set the appropriate snippet engine based on installed plugins like LuaSnip, mini.snippets, nvim-snippy, or vim-vsnip. It falls back to 'nvim' if a global vim.snippet is available. This ensures Neogen integrates seamlessly with your existing snippet setup.

```lua
opts = function(_, opts) 
  if opts.snippet_engine ~= nil then 
    return 
  end 
 
  local map = { 
    ["LuaSnip"] = "luasnip", 
    ["mini.snippets"] = "mini", 
    ["nvim-snippy"] = "snippy", 
    ["vim-vsnip"] = "vsnip", 
  } 
 
  for plugin, engine in pairs(map) do 
    if LazyVim.has(plugin) then 
      opts.snippet_engine = engine 
      return 
    end 
  end 
 
  if vim.snippet then 
    opts.snippet_engine = "nvim" 
  end 
end 

```

--------------------------------

### Install friendly-snippets Plugin

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua table simply defines the installation of the 'rafamadriz/friendly-snippets' plugin. This plugin provides a collection of pre-defined snippets that can be used with snippet engines like nvim-snippets.

```lua
{ "rafamadriz/friendly-snippets" }
```

--------------------------------

### Configure mason.nvim for tool installation

Source: <https://www.lazyvim.org/extras/lang/clangd>

This snippet configures mason.nvim to automatically ensure that the codelldb debugger is installed. It is used as an optional dependency within the LazyVim plugin specification.

```lua
opts = { ensure_installed = { "codelldb" } }
```

```lua
{
  "mason-org/mason.nvim",
  optional = true,
  opts = { ensure_installed = { "codelldb" } },
}
```

--------------------------------

### Neogen Plugin Setup and Keybindings (Lua)

Source: <https://www.lazyvim.org/extras/coding/neogen>

This Lua code defines the configuration for the 'danymat/neogen' plugin within a LazyVim setup. It specifies dependencies, the command to activate the plugin ('Neogen'), and a keybinding (<leader>cn) to trigger the 'generate' function for creating code annotations. It also includes the snippet engine detection logic.

```lua
{ 
  "danymat/neogen", 
  dependencies = LazyVim.has("mini.snippets") and { "mini.snippets" } or {}, 
  cmd = "Neogen", 
  keys = { 
    { 
      "<leader>cn", 
      function() 
        require("neogen").generate() 
      end, 
      desc = "Generate Annotations (Neogen)", 
    }, 
  }, 
  opts = function(_, opts) 
    if opts.snippet_engine ~= nil then 
      return 
    end 
 
    local map = { 
      ["LuaSnip"] = "luasnip", 
      ["mini.snippets"] = "mini", 
      ["nvim-snippy"] = "snippy", 
      ["vim-vsnip"] = "vsnip", 
    } 
 
    for plugin, engine in pairs(map) do 
      if LazyVim.has(plugin) then 
        opts.snippet_engine = engine 
        return 
      end 
    end 
 
    if vim.snippet then 
      opts.snippet_engine = "nvim" 
    end 
  end, 
} 

```

--------------------------------

### Configure fzf-lua in LazyVim

Source: <https://www.lazyvim.org/extras/editor/fzf>

This snippet defines the setup function for fzf-lua, configuring keybindings for navigation, integration with trouble.nvim, image previewers, and custom UI layouts for vim.ui.select.

```lua
opts = function(_, opts)  
  local fzf = require("fzf-lua")  
  local config = fzf.config  
  local actions = fzf.actions  
  
  -- Quickfix  
  config.defaults.keymap.fzf["ctrl-q"] = "select-all+accept"  
  config.defaults.keymap.fzf["ctrl-u"] = "half-page-up"  
  config.defaults.keymap.fzf["ctrl-d"] = "half-page-down"  
  config.defaults.keymap.fzf["ctrl-x"] = "jump"  
  config.defaults.keymap.fzf["ctrl-f"] = "preview-page-down"  
  config.defaults.keymap.fzf["ctrl-b"] = "preview-page-up"  
  config.defaults.keymap.builtin["<c-f>"] = "preview-page-down"  
  config.defaults.keymap.builtin["<c-b>"] = "preview-page-up"  
  
  -- Trouble  
  if LazyVim.has("trouble.nvim") then  
    config.defaults.actions.files["ctrl-t"] = require("trouble.sources.fzf").actions.open  
  end  
  
  -- Toggle root dir / cwd  
  config.defaults.actions.files["ctrl-r"] = function(_, ctx)  
    local o = vim.deepcopy(ctx.__call_opts)  
    o.root = o.root == false  
    o.cwd = nil  
    o.buf = ctx.__CTX.bufnr  
    LazyVim.pick.open(ctx.__INFO.cmd, o)  
  end  
  config.defaults.actions.files["alt-c"] = config.defaults.actions.files["ctrl-r"]  
  config.set_action_helpstr(config.defaults.actions.files["ctrl-r"], "toggle-root-dir")  
  
  local img_previewer ---@type string[]?  
  for _, v in ipairs({  
    { cmd = "ueberzug", args = {} },  
    { cmd = "chafa", args = { "{file}", "--format=symbols" } },  
    { cmd = "viu", args = { "-b" } },  
  }) do  
    if vim.fn.executable(v.cmd) == 1 then  
      img_previewer = vim.list_extend({ v.cmd }, v.args)  
      break  
    end  
  end  
  
  return {  
    "default-title",  
    fzf_colors = true,  
    fzf_opts = {  
      ["--no-scrollbar"] = true,  
    },  
    defaults = {  
      formatter = "path.dirname_first",  
    },  
    previewers = {  
      builtin = {  
        extensions = {  
          ["png"] = img_previewer,  
          ["jpg"] = img_previewer,  
          ["jpeg"] = img_previewer,  
          ["gif"] = img_previewer,  
          ["webp"] = img_previewer,  
        },  
        ueberzug_scaler = "fit_contain",  
      },  
    },  
    ui_select = function(fzf_opts, items)  
      return vim.tbl_deep_extend("force", fzf_opts, {  
        prompt = " ",  
        winopts = {  
          title = " " .. vim.trim((fzf_opts.prompt or "Select"):gsub("%s*:%s*$", "")) .. " ",  
          title_pos = "center",  
        },  
      }, fzf_opts.kind == "codeaction" and {  
        winopts = {  
          layout = "vertical",  
          height = math.floor(math.min(vim.o.lines * 0.8 - 16, #items + 4) + 0.5) + 16,  
          width = 0.5,  
          preview = not vim.tbl_isempty(vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })) and {  
            layout = "vertical",  
            vertical = "down:15,border-top",  
            hidden = "hidden",  
          } or {  
            layout = "vertical",  
            vertical = "down:15,border-top",  
          },  
        },  
      } or {  
        winopts = {  
          width = 0.5,  
          height = math.floor(math.min(vim.o.lines * 0.8, #items + 4) + 0.5),  
        },  
      })  
    end,  
    winopts = {  
      width = 0.8,  
      height = 0.8,  
      row = 0.5,  
      col = 0.5,  
      preview = {  
        scrollchars = { "┃", "" },  
      },  
    },  
    files = {  
      cwd_prompt = false,  
      actions = {  
        ["alt-i"] = { actions.toggle_ignore },  
        ["alt-h"] = { actions.toggle_hidden },  
      },  
    },  
    grep = {  
      actions = {  
        ["alt-i"] = { actions.toggle_ignore },  
        ["alt-h"] = { actions.toggle_hidden },  
      },  
    },  
    lsp = {  
      symbols = {  
        symbol_hl = function(s)  
          return "TroubleIcon" .. s  
        end,  
        symbol_fmt = function(s)  
          return s:lower() .. "\t"  
        end,  
        child_prefix = false,  
      },  
      code_actions = {  
        previewer = vim.fn.executable("delta") == 1 and "codeaction_native" or nil,  
      },  
    },  
  }  
end
```

--------------------------------

### Configure mason.nvim for Dotnet tools

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Configures mason.nvim to automatically install essential Dotnet development tools like csharpier, netcoredbg, and fantomas.

```lua
opts = { ensure_installed = { "csharpier", "netcoredbg", "fantomas" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "csharpier", "netcoredbg", "fantomas" } },
}
```

--------------------------------

### LazyVim Edgy.nvim Plugin Setup (Lua)

Source: <https://www.lazyvim.org/extras/ui/edgy>

Configuration for the edgy.nvim plugin within LazyVim, including its event trigger, keybindings for toggling and selecting windows, and initial options.

```lua
{
  "folke/edgy.nvim",
  event = "VeryLazy",
  keys = {
    {
      "<leader>ue",
      function()
        require("edgy").toggle()
      end,
      desc = "Edgy Toggle",
    },
    -- stylua: ignore
    { "<leader>uE", function() require("edgy").select() end, desc = "Edgy Select Window" },
  },
  opts = function()
    local opts = {
      bottom = {
        {
          ft = "toggleterm",
          size = { height = 0.4 },
          filter = function(buf, win)
            return vim.api.nvim_win_get_config(win).relative == ""
          end,
        },
        {
          ft = "noice",
          size = { height = 0.4 },
          filter = function(buf, win)
            return vim.api.nvim_win_get_config(win).relative == ""
          end,
        },
        "Trouble",
        { ft = "qf", title = "QuickFix" },
        {
          ft = "help",
          size = { height = 20 },
          -- don't open help files in edgy that we're editing
          filter = function(buf)
            return vim.bo[buf].buftype == "help"
          end,
        },
        { title = "Spectre", ft = "spectre_panel", size = { height = 0.4 } },
        { title = "Neotest Output", ft = "neotest-output-panel", size = { height = 15 } },
      },
      left = {
        { title = "Neotest Summary", ft = "neotest-summary" },
        -- "neo-tree",
      },

```

--------------------------------

### Install nvim-cmp with nvim-snippets and friendly-snippets

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua configuration installs the nvim-cmp autocompletion engine along with its dependencies for snippet support. It includes nvim-snippets and the friendly-snippets plugin, enabling advanced snippet functionality within Neovim. The configuration also sets up snippet expansion.

```lua
{
  "hrsh7th/nvim-cmp",
  dependencies = {
    {
      "garymjr/nvim-snippets",
      opts = {
        friendly_snippets = true,
      },
      dependencies = { "rafamadriz/friendly-snippets" },
    },
  },
  opts = function(_, opts)
    opts.snippet = {
      expand = function(item)
        return LazyVim.cmp.expand(item.body)
      end,
    }
    if LazyVim.has("nvim-snippets") then
      table.insert(opts.sources, { name = "snippets" })
    end
  end,
}
```

--------------------------------

### Configure nvim-treesitter for Kotlin

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Enables syntax highlighting for Kotlin files by ensuring the kotlin parser is installed via nvim-treesitter.

```lua
opts = { ensure_installed = { "kotlin" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "kotlin" } },
}
```

--------------------------------

### Configure nvim-treesitter for R

Source: <https://www.lazyvim.org/extras/lang/r>

Ensures R and Rnoweb parsers are installed via nvim-treesitter.

```lua
opts = { ensure_installed = { "r", "rnoweb" } }
```

```lua
{  
  "nvim-treesitter/nvim-treesitter",  
  opts = { ensure_installed = { "r", "rnoweb" } },  
}
```

--------------------------------

### Configure UI with mini.starter in LazyVim

Source: <https://www.lazyvim.org/configuration/examples>

This snippet shows how to replace the default alpha plugin with mini.starter for a custom UI experience in LazyVim. It imports the necessary plugin configuration.

```lua
-- use mini.starter instead of alpha
{ import = "lazyvim.plugins.extras.ui.mini-starter" }
```

--------------------------------

### Install nvim-snippets with Friendly Snippets Support

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua configuration installs the nvim-snippets plugin, enabling friendly snippet functionality. It explicitly sets `friendly_snippets = true` and lists 'rafamadriz/friendly-snippets' as a dependency, ensuring a robust snippet experience.

```lua
{
  "garymjr/nvim-snippets",
  opts = {
    friendly_snippets = true,
  },
  dependencies = { "rafamadriz/friendly-snippets" },
}
```

--------------------------------

### Configure vim-startuptime options and specification

Source: <https://www.lazyvim.org/extras/util/startuptime>

Defines the default options and the plugin specification for dstein64/vim-startuptime. The configuration sets the number of startup tries to 10 and registers the StartupTime command.

```lua
opts = {}
```

```lua
{
  "dstein64/vim-startuptime",
  cmd = "StartupTime",
  config = function()
    vim.g.startuptime_tries = 10
  end,
}
```

--------------------------------

### Configure Black with mason.nvim

Source: <https://www.lazyvim.org/extras/formatting/black>

Adds the Black formatter to the list of tools managed by mason.nvim to ensure it is installed automatically.

```lua
opts = function(_, opts) table.insert(opts.ensure_installed, "black") end
```

```lua
{
  "mason-org/mason.nvim",
  opts = function(_, opts)
    table.insert(opts.ensure_installed, "black")
  end,
}
```

--------------------------------

### Configure mason-nvim-dap.nvim Plugin

Source: <https://www.lazyvim.org/extras/lang/typescript>

Sets up the mason-nvim-dap.nvim plugin for LazyVim, an optional plugin for managing DAP adapters. It configures automatic installation, excluding the deprecated 'chrome' adapter in favor of 'js-debug-adapter'.

```lua
opts = {
  -- chrome adapter is deprecated, use js-debug-adapter instead
  automatic_installation = { exclude = { "chrome" } },
}
```

```lua
{
  "jay-babu/mason-nvim-dap.nvim",
  optional = true,
  opts = {
    -- chrome adapter is deprecated, use js-debug-adapter instead
    automatic_installation = { exclude = { "chrome" } },
  },
}
```

--------------------------------

### Setup nvim-lspconfig with yamlls and SchemaStore Integration

Source: <https://www.lazyvim.org/extras/lang/yaml>

This configuration sets up the nvim-lspconfig plugin to use the yamlls language server. It includes specific capabilities for line folding and integrates SchemaStore.nvim to provide YAML schemas, disabling the built-in schemaStore support to avoid conflicts.

```lua
opts = {
  -- make sure mason installs the server
  servers = {
    yamlls = {
      -- Have to add this for yamlls to understand that we support line folding
      capabilities = {
        textDocument = {
          foldingRange = {
            dynamicRegistration = false,
            lineFoldingOnly = true,
          },
        },
      },
      -- lazy-load schemastore when needed
      before_init = function(_, new_config)
        new_config.settings.yaml.schemas = vim.tbl_deep_extend(
          "force",
          new_config.settings.yaml.schemas or {},
          require("schemastore").yaml.schemas()
        )
      end,
      settings = {
        redhat = { telemetry = { enabled = false } },
        yaml = {
          keyOrdering = false,
          format = {
            enable = true,
          },
          validate = true,
          schemaStore = {
            -- Must disable built-in schemaStore support to use
            -- schemas from SchemaStore.nvim plugin
            enable = false,
            -- Avoid TypeError: Cannot read properties of undefined (reading 'length')
            url = "",
          },
        },
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    -- make sure mason installs the server
    servers = {
      yamlls = {
        -- Have to add this for yamlls to understand that we support line folding
        capabilities = {
          textDocument = {
            foldingRange = {
              dynamicRegistration = false,
              lineFoldingOnly = true,
            },
          },
        },
        -- lazy-load schemastore when needed
        before_init = function(_, new_config)
          new_config.settings.yaml.schemas = vim.tbl_deep_extend(
            "force",
            new_config.settings.yaml.schemas or {},
            require("schemastore").yaml.schemas()
          )
        end,
        settings = {
          redhat = { telemetry = { enabled = false } },
          yaml = {
            keyOrdering = false,
            format = {
              enable = true,
            },
            validate = true,
            schemaStore = {
              -- Must disable built-in schemaStore support to use
              -- schemas from SchemaStore.nvim plugin
              enable = false,
              -- Avoid TypeError: Cannot read properties of undefined (reading 'length')
              url = "",
            },
          },
        },
      },
    },
  },
}
```

--------------------------------

### Configure Project-Specific LSP Settings

Source: <https://www.lazyvim.org/news>

The `neoconf.nvim` plugin has been moved to extras. Project-specific LSP settings can now be managed using a `.lazy.lua` file, offering a more localized and flexible configuration approach.

```lua
-- moved neoconf.nvim to extras.
-- Project specific LSP settings can be done with a .lazy.lua file instead.
```

--------------------------------

### Ensure Terraform tools are installed with mason.nvim

Source: <https://www.lazyvim.org/extras/lang/terraform>

This configuration ensures that the 'tflint' tool is installed via mason.nvim. Tflint is a popular linter for Terraform code, helping to catch potential issues and enforce best practices.

```lua
opts = { ensure_installed = { "tflint" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "tflint" } },
}
```

--------------------------------

### Configure LSP Servers and Mason Integration

Source: <https://www.lazyvim.org/plugins/lsp>

This Lua code iterates through configured LSP servers to set up keymaps, inlay hints, folding, and code lenses. It also integrates with mason-lspconfig to automatically install and manage LSP servers based on the provided options.

```lua
local names = vim.tbl_keys(opts.servers)
table.sort(names)
for _, server in ipairs(names) do
  local server_opts = opts.servers[server]
  if type(server_opts) == "table" and server_opts.keys then
    require("lazyvim.plugins.lsp.keymaps").set({ name = server ~= "*" and server or nil }, server_opts.keys)
  end
end

if opts.inlay_hints.enabled then
  Snacks.util.lsp.on({ method = "textDocument/inlayHint" }, function(buffer)
    if vim.api.nvim_buf_is_valid(buffer) and vim.bo[buffer].buftype == "" and not vim.tbl_contains(opts.inlay_hints.exclude, vim.bo[buffer].filetype) then
      vim.lsp.inlay_hint.enable(true, { bufnr = buffer })
    end
  end)
end

if opts.codelens.enabled and vim.lsp.codelens then
  Snacks.util.lsp.on({ method = "textDocument/codeLens" }, function(buffer)
    vim.lsp.codelens.refresh()
    vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
      buffer = buffer,
      callback = vim.lsp.codelens.refresh,
    })
  end)
end
```

--------------------------------

### Configure Indent-Blankline with Snacks Integration (Lua)

Source: <https://www.lazyvim.org/extras/ui/indent-blankline>

This snippet configures the indent-blankline.nvim plugin, integrating it with snacks.nvim for toggling indentation guides. It sets custom indentation characters and excludes specific filetypes from showing indentation guides.

```lua
opts = function()
  Snacks.toggle({
    name = "Indention Guides",
    get = function()
      return require("ibl.config").get_config(0).enabled
    end,
    set = function(state)
      require("ibl").setup_buffer(0, { enabled = state })
    end,
  }):map("<leader>ug")

  return {
    indent = {
      char = "│",
      tab_char = "│",
    },
    scope = { show_start = false, show_end = false },
    exclude = {
      filetypes = {
        "Trouble",
        "alpha",
        "dashboard",
        "help",
        "lazy",
        "mason",
        "neo-tree",
        "notify",
        "snacks_dashboard",
        "snacks_notif",
        "snacks_terminal",
        "snacks_win",
        "toggleterm",
        "trouble",
      },
    },
  }
end
```

```lua
{
  "lukas-reineke/indent-blankline.nvim",
  event = "LazyFile",
  opts = function()
    Snacks.toggle({
      name = "Indention Guides",
      get = function()
        return require("ibl.config").get_config(0).enabled
      end,
      set = function(state)
        require("ibl").setup_buffer(0, { enabled = state })
      end,
    }):map("<leader>ug")

    return {
      indent = {
        char = "│",
        tab_char = "│",
      },
      scope = { show_start = false, show_end = false },
      exclude = {
        filetypes = {
          "Trouble",
          "alpha",
          "dashboard",
          "help",
          "lazy",
          "mason",
          "neo-tree",
          "notify",
          "snacks_dashboard",
          "snacks_notif",
          "snacks_terminal",
          "snacks_win",
          "toggleterm",
          "trouble",
        },
      },
    }
  end,
  main = "ibl",
}
```

--------------------------------

### Configure nvim-treesitter for Ruby

Source: <https://www.lazyvim.org/extras/lang/ruby>

Ensures the Ruby parser is installed for syntax highlighting and code analysis.

```lua
opts = { ensure_installed = { "ruby" } }

{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "ruby" } },
}
```

--------------------------------

### Configure mason.nvim for Twig tools

Source: <https://www.lazyvim.org/extras/lang/twig>

Ensures that twigcs and twig-cs-fixer are installed via Mason for linting and formatting.

```lua
opts = {
  ensure_installed = {
    "twigcs",
    "twig-cs-fixer",
  },
}
```

```lua
{
  "mason-org/mason.nvim",
  opts = {
    ensure_installed = {
      "twigcs",
      "twig-cs-fixer",
    },
  },
}
```

--------------------------------

### Configure Neovim LSP Client with LazyVim

Source: <https://www.lazyvim.org/plugins/lsp>

Sets up the Neovim LSP client using the nvim-lspconfig plugin. It configures diagnostics, inlay hints, code lenses, and folding. It also provides a structure for server-specific configurations and a fallback setup function.

```lua
{
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason.nvim",
    { "mason-org/mason-lspconfig.nvim", config = function() end },
  },
  opts_extend = { "servers.*.keys" },
  opts = function()
    ---@class PluginLspOpts
    local ret = {
      -- options for vim.diagnostic.config()
      ---@type vim.diagnostic.Opts
      diagnostics = {
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
          -- this will set set the prefix to a function that returns the diagnostics icon based on the severity
          -- prefix = "icons",
        },
        severity_sort = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = LazyVim.config.icons.diagnostics.Error,
            [vim.diagnostic.severity.WARN] = LazyVim.config.icons.diagnostics.Warn,
            [vim.diagnostic.severity.HINT] = LazyVim.config.icons.diagnostics.Hint,
            [vim.diagnostic.severity.INFO] = LazyVim.config.icons.diagnostics.Info,
          },
        },
      },
      -- Enable this to enable the builtin LSP inlay hints on Neovim.
      -- Be aware that you also will need to properly configure your LSP server to
      -- provide the inlay hints.
      inlay_hints = {
        enabled = true,
        exclude = { "vue" }, -- filetypes for which you don't want to enable inlay hints
      },
      -- Enable this to enable the builtin LSP code lenses on Neovim.
      -- Be aware that you also will need to properly configure your LSP server to
      -- provide the code lenses.
      codelens = {
        enabled = false,
      },
      -- Enable this to enable the builtin LSP folding on Neovim.
      -- Be aware that you also will need to properly configure your LSP server to
      -- provide the folds.
      folds = {
        enabled = true,
      },
      -- options for vim.lsp.buf.format
      -- `bufnr` and `filter` is handled by the LazyVim formatter,
      -- but can be also overridden when specified
      format = {
        formatting_options = nil,
        timeout_ms = nil,
      },
      -- LSP Server Settings
      -- Sets the default configuration for an LSP client (or all clients if the special name "*" is used).
      ---@alias lazyvim.lsp.Config vim.lsp.Config|{mason?:boolean, enabled?:boolean, keys?:LazyKeysLspSpec[]}
      ---@type table<string, lazyvim.lsp.Config|boolean>
      servers = {
        -- configuration for all lsp servers
        ["*"],
        capabilities = {
          workspace = {
            fileOperations = {
            },
          },
        },
      },
      -- you can do any additional lsp server setup here
      -- return true if you don't want this server to be setup with lspconfig
      ---@type table<string, fun(server:string, opts: vim.lsp.Config):boolean?>
      setup = {
        -- example to setup with typescript.nvim
        -- tsserver = function(_, opts)
        --   require("typescript").setup({ server = opts })
        --   return true
        -- end,
        -- Specify * to use this function as a fallback for any server
        -- ["*"] = function(server, opts) end,
      },
    }
    return ret
  end,
}
```

--------------------------------

### Configure Linting with nvim-lint for Go

Source: <https://www.lazyvim.org/extras/lang/go>

Integrates nvim-lint for linting Go files. It specifies 'golangci-lint' as the linter for the 'go' filetype and ensures it's installed via mason.nvim.

```lua
opts = {
  linters_by_ft = {
    go = { "golangcilint" },
  },
}
```

```lua
{ "mfussenegger/nvim-lint", optional = true, dependencies = { { "mason-org/mason.nvim", opts = { ensure_installed = { "golangci-lint" } } } }, opts = {
    linters_by_ft = {
      go = { "golangcilint" },
    },
  } }
```

--------------------------------

### Supermaven-nvim with Blink.compat Integration

Source: <https://www.lazyvim.org/extras/ai/supermaven>

Configures supermaven-nvim alongside the saghen/blink.compat plugin. This setup might be used for specific compatibility or feature enhancements when using both plugins.

```lua
opts = nil
```

```lua
{ "supermaven-nvim", "saghen/blink.compat" }
```

--------------------------------

### Configure sidekick.nvim Plugin

Source: <https://www.lazyvim.org/extras/ai/sidekick>

Sets up Sidekick NES actions and defines keybindings for CLI interaction, toggling, and sending context to the AI.

```lua
opts = function()  
  -- Accept inline suggestions or next edits  
  LazyVim.cmp.actions.ai_nes = function()  
    local Nes = require("sidekick.nes")  
    if Nes.have() and (Nes.jump() or Nes.apply()) then  
      return true  
    end  
  end  
  Snacks.toggle({  
    name = "Sidekick NES",  
    get = function()  
      return require("sidekick.nes").enabled  
    end,  
    set = function(state)  
      require("sidekick.nes").enable(state)  
    end,  
  }):map("<leader>uN")  
end
```

```lua
{
  "folke/sidekick.nvim",
  opts = function() 
    LazyVim.cmp.actions.ai_nes = function() 
      local Nes = require("sidekick.nes") 
      if Nes.have() and (Nes.jump() or Nes.apply()) then 
        return true 
      end 
    end 
    Snacks.toggle({ 
      name = "Sidekick NES", 
      get = function() return require("sidekick.nes").enabled end, 
      set = function(state) require("sidekick.nes").enable(state) end, 
    }):map("<leader>uN") 
  end,
  keys = {
    { "<tab>", LazyVim.cmp.map({ "ai_nes" }, "<tab>"), mode = { "n" }, expr = true },
    { "<c-.>", function() require("sidekick.cli").focus() end, desc = "Sidekick Focus", mode = { "n", "t", "i", "x" } },
    { "<leader>aa", function() require("sidekick.cli").toggle() end, desc = "Sidekick Toggle CLI" },
    { "<leader>as", function() require("sidekick.cli").select() end, desc = "Select CLI" },
    { "<leader>ad", function() require("sidekick.cli").close() end, desc = "Detach a CLI Session" },
    { "<leader>at", function() require("sidekick.cli").send({ msg = "{this}" }) end, mode = { "x", "n" }, desc = "Send This" },
    { "<leader>af", function() require("sidekick.cli").send({ msg = "{file}" }) end, desc = "Send File" },
    { "<leader>av", function() require("sidekick.cli").send({ msg = "{selection}" }) end, mode = { "x" }, desc = "Send Visual Selection" },
    { "<leader>ap", function() require("sidekick.cli").prompt() end, mode = { "n", "x" }, desc = "Sidekick Select Prompt" },
  },
}
```

--------------------------------

### Configure nvim-treesitter for Dockerfile support

Source: <https://www.lazyvim.org/extras/lang/docker>

Sets up nvim-treesitter to ensure the dockerfile parser is installed. This enables syntax highlighting and code navigation for Dockerfiles.

```lua
opts = { ensure_installed = { "dockerfile" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "dockerfile" } },
}
```

--------------------------------

### Configure Elm tools with mason.nvim

Source: <https://www.lazyvim.org/extras/lang/elm>

Ensures that the elm-format tool is installed via mason.nvim. This allows for consistent code formatting across the project.

```lua
opts = { ensure_installed = { "elm-format" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "elm-format" } },
}
```

--------------------------------

### Configure mason.nvim for Docker tools

Source: <https://www.lazyvim.org/extras/lang/docker>

Configures mason.nvim to automatically install the hadolint linter. This ensures the necessary binary is available for linting Dockerfiles.

```lua
opts = { ensure_installed = { "hadolint" } }
```

```lua
{
  "mason.nvim",
  opts = { ensure_installed = { "hadolint" } },
}
```

--------------------------------

### Configure mason.nvim for Haskell Debug Adapter

Source: <https://www.lazyvim.org/extras/lang/haskell>

Installs the Haskell debug adapter using mason.nvim, enabling debugging capabilities for Haskell projects within the IDE.

```lua
opts = { ensure_installed = { "haskell-debug-adapter" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "haskell-debug-adapter" } },
}
```

--------------------------------

### Configure conform.nvim for Markdown formatting

Source: <https://www.lazyvim.org/extras/lang/markdown>

Sets up formatters for Markdown and MDX files, including conditional logic for table of contents and linting.

```lua
opts = {
  formatters = {
    ["markdown-toc"] = {
      condition = function(_, ctx)
        for _, line in ipairs(vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)) do
          if line:find("<!%-%- toc %-%->") then
            return true
          end
        end
      end,
    },
    ["markdownlint-cli2"] = {
      condition = function(_, ctx)
        local diag = vim.tbl_filter(function(d)
          return d.source == "markdownlint"
        end, vim.diagnostic.get(ctx.buf))
        return #diag > 0
      end,
    },
  },
  formatters_by_ft = {
    ["markdown"] = { "prettier", "markdownlint-cli2", "markdown-toc" },
    ["markdown.mdx"] = { "prettier", "markdownlint-cli2", "markdown-toc" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters = {
      ["markdown-toc"] = {
        condition = function(_, ctx)
          for _, line in ipairs(vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)) do
            if line:find("<!%-%- toc %-%->") then
              return true
            end
          end
        end,
      },
      ["markdownlint-cli2"] = {
        condition = function(_, ctx)
          local diag = vim.tbl_filter(function(d)
            return d.source == "markdownlint"
          end, vim.diagnostic.get(ctx.buf))
          return #diag > 0
        end,
      },
    },
    formatters_by_ft = {
      ["markdown"] = { "prettier", "markdownlint-cli2", "markdown-toc" },
      ["markdown.mdx"] = { "prettier", "markdownlint-cli2", "markdown-toc" },
    },
  },
}
```

--------------------------------

### Configure neotest-python in LazyVim

Source: <https://www.lazyvim.org/extras/lang/python>

Sets up the neotest-python plugin for running Python tests. The 'opts = nil' indicates that default settings are used, or no specific configuration is required beyond basic setup.

```lua
opts = nil
```

```lua
{
  "nvim-neotest/neotest-python",
}
```

--------------------------------

### Configure mason.nvim for Kotlin

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Configures mason.nvim to automatically install the ktlint package. This ensures the necessary linting tools are available in the development environment.

```lua
opts = { ensure_installed = { "ktlint" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "ktlint" } },
}
```

--------------------------------

### Enable Nushell Treesitter Parsing

Source: <https://www.lazyvim.org/extras/lang/nushell>

This snippet configures the nvim-treesitter plugin to ensure the Nushell grammar ('nu') is installed and available for syntax highlighting. It's essential for accurate code parsing and highlighting within Neovim for Nushell files. Requires nvim-treesitter to be installed.

```lua
opts = { ensure_installed = { "nu" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "nu" } },
}
```

--------------------------------

### Setup vim-dadbod Plugin (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

Configuration for the vim-dadbod plugin, which provides database interaction capabilities within Neovim. This snippet defines the plugin and its command for execution.

```lua
{
  "tpope/vim-dadbod",
  cmd = "DB",
}
```

--------------------------------

### Configure nvim-treesitter for Scala

Source: <https://www.lazyvim.org/extras/lang/scala>

Configures nvim-treesitter to ensure the Scala parser is installed for syntax highlighting.

```lua
opts = { ensure_installed = { "scala" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "scala" } },
}
```

--------------------------------

### Harpoon2 Plugin Setup and Keybindings

Source: <https://www.lazyvim.org/extras/editor/harpoon2>

This Lua code snippet sets up the Harpoon2 plugin within a Neovim configuration. It includes defining keybindings for adding files to the harpoon list, toggling the quick menu, and selecting specific files by number. This code is intended for use with plugin managers like Lazy.nvim.

```lua
{
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  opts = {
    menu = {
      width = vim.api.nvim_win_get_width(0) - 4,
    },
    settings = {
      save_on_toggle = true,
    },
  },
  keys = function()
    local keys = {
      {
        "<leader>H",
        function() require("harpoon"):list():add() end,
        desc = "Harpoon File",
      },
      {
        "<leader>h",
        function() local harpoon = require("harpoon") harpoon.ui:toggle_quick_menu(harpoon:list()) end,
        desc = "Harpoon Quick Menu",
      },
    }

    for i = 1, 9 do
      table.insert(keys, {
        "<leader>" .. i,
        function() require("harpoon"):list():select(i) end,
        desc = "Harpoon to File " .. i,
      })
    end
    return keys
  end,
}

```

--------------------------------

### Configure nvim-lspconfig for Dotnet

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Sets up the LSP servers for C# (OmniSharp) and F# (fsautocomplete), including custom handlers for definition navigation.

```lua
opts = {
  servers = {
    fsautocomplete = {},
    omnisharp = {
      handlers = {
        ["textDocument/definition"] = function(...) return require("omnisharp_extended").handler(...) end,
      },
      keys = {
        { "gd", LazyVim.has("telescope.nvim") and function() require("omnisharp_extended").telescope_lsp_definitions() end or function() require("omnisharp_extended").lsp_definitions() end, desc = "Goto Definition" },
      },
      enable_roslyn_analyzers = true,
      organize_imports_on_format = true,
      enable_import_completion = true,
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      fsautocomplete = {},
      omnisharp = {
        handlers = {
          ["textDocument/definition"] = function(...) return require("omnisharp_extended").handler(...) end,
        },
        keys = {
          { "gd", LazyVim.has("telescope.nvim") and function() require("omnisharp_extended").telescope_lsp_definitions() end or function() require("omnisharp_extended").lsp_definitions() end, desc = "Goto Definition" },
        },
        enable_roslyn_analyzers = true,
        organize_imports_on_format = true,
        enable_import_completion = true,
      },
    },
  },
}
```

--------------------------------

### Configure Mini.icons Icon Set

Source: <https://www.lazyvim.org/plugins/ui>

Configures custom icons for specific file types and filenames using the mini.icons plugin. Includes a mock setup for compatibility with nvim-web-devicons.

```lua
opts = { file = { [".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" }, ["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" }, }, filetype = { dotenv = { glyph = "", hl = "MiniIconsYellow" }, }, }
```

```lua
{ "nvim-mini/mini.icons", lazy = true, opts = { file = { [".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" }, ["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" }, }, filetype = { dotenv = { glyph = "", hl = "MiniIconsYellow" }, }, }, init = function() package.preload["nvim-web-devicons"] = function() require("mini.icons").mock_nvim_web_devicons() return package.loaded["nvim-web-devicons"] end end, }
```

--------------------------------

### Configure Typst Treesitter Support

Source: <https://www.lazyvim.org/extras/lang/typst>

Configures nvim-treesitter to ensure the typst parser is installed for syntax highlighting.

```lua
opts = { ensure_installed = { "typst" }, }
```

```lua
{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "typst" }, }, }
```

--------------------------------

### Setup texlab LSP Server for LaTeX

Source: <https://www.lazyvim.org/extras/lang/tex>

This snippet configures the nvim-lspconfig plugin to set up the 'texlab' language server for LaTeX development. It includes custom keybindings for accessing Vimtex documentation directly from the LSP configuration.

```lua
opts = { 
  servers = { 
    texlab = { 
      keys = { 
        { "<Leader>K", "<plug>(vimtex-doc-package)", desc = "Vimtex Docs", silent = true }, 
      }, 
    }, 
  }, 
}
```

```lua
{ 
  "neovim/nvim-lspconfig", 
  optional = true, 
  opts = { 
    servers = { 
      texlab = { 
        keys = { 
          { "<Leader>K", "<plug>(vimtex-doc-package)", desc = "Vimtex Docs", silent = true }, 
        }, 
      }, 
    }, 
  }, 
}
```

--------------------------------

### Configure mini.indentscope Options

Source: <https://www.lazyvim.org/extras/ui/mini-indentscope>

Sets the symbol and options for the mini.indentscope plugin. The symbol is used for the indent guide, and try_as_border attempts to use it as a border.

```lua
opts = {
  symbol = "│",
  options = { try_as_border = true },
}
```

--------------------------------

### Add Project Item to mini.starter

Source: <https://www.lazyvim.org/extras/util/project>

Integrates project selection into the mini.starter plugin by adding a new item to its list of actions. This allows users to select projects directly from the starter menu.

```lua
opts = function(_, opts)
  local items = {
    {
      name = "Projects (util.project)",
      action = pick,
      section = string.rep(" ", 22) .. "Telescope",
    },
  }
  vim.list_extend(opts.items, items)
end

```

```lua
{
  "nvim-mini/mini.starter",
  optional = true,
  opts = function(_, opts)
    local items = {
      {
        name = "Projects (util.project)",
        action = pick,
        section = string.rep(" ", 22) .. "Telescope",
      },
    }
    vim.list_extend(opts.items, items)
  end,
}

```

--------------------------------

### Full LazyVim plugin specification for mini.hipatterns

Source: <https://www.lazyvim.org/extras/util/mini-hipatterns>

A complete LazyVim plugin definition including setup, configuration, and autocommands for dynamic Tailwind CSS highlighting.

```lua
{
  "nvim-mini/mini.hipatterns",
  recommended = true,
  desc = "Highlight colors in your code. Also includes Tailwind CSS support.",
  event = "LazyFile",
  opts = function() 
    local hi = require("mini.hipatterns") 
    return {
      tailwind = {
        enabled = true,
        ft = {
          "astro", "css", "heex", "html", "html-eex", "javascript", "javascriptreact", "rust", "svelte", "typescript", "typescriptreact", "vue",
        },
        style = "full",
      },
      highlighters = {
        hex_color = hi.gen_highlighter.hex_color({ priority = 2000 }),
        shorthand = {
          pattern = "()#%x%x%x()%f[^%x%w]",
          group = function(_, _, data)
            local match = data.full_match
            local r, g, b = match:sub(2, 2), match:sub(3, 3), match:sub(4, 4)
            local hex_color = "#" .. r .. r .. g .. g .. b .. b
            return MiniHipatterns.compute_hex_color_group(hex_color, "bg")
          end,
          extmark_opts = { priority = 2000 },
        },
      },
    }
  end,
  config = function(_, opts) 
    if type(opts.tailwind) == "table" and opts.tailwind.enabled then
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function() M.hl = {} end,
      })
      opts.highlighters.tailwind = {
        pattern = function()
          if not vim.tbl_contains(opts.tailwind.ft, vim.bo.filetype) then return end
          if opts.tailwind.style == "full" then return "%f[%w:-]()[%w:-]+%-[a-z%-]+%-%d+()%f[^%w:-]"
          elseif opts.tailwind.style == "compact" then return "%f[%w:-][%w:-]+%-()[a-z%-]+%-%d+()%f[^%w:-]" end
        end,
        group = function(_, _, m)
          local match = m.full_match
          local color, shade = match:match("[%w-]+%-([a-z%-]+)%-(%d+)")
          shade = tonumber(shade)
          local bg = vim.tbl_get(M.colors, color, shade)
          if bg then
            local hl = "MiniHipatternsTailwind" .. color .. shade
            if not M.hl[hl] then
              M.hl[hl] = true
              local bg_shade = shade == 500 and 950 or shade < 500 and 900 or 100
              local fg = vim.tbl_get(M.colors, color, bg_shade)
              vim.api.nvim_set_hl(0, hl, { bg = "#" .. bg, fg = "#" .. fg })
            end
            return hl
          end
        end,
        extmark_opts = { priority = 2000 },
      }
    end
    require("mini.hipatterns").setup(opts)
  end,
}
```

--------------------------------

### Configure nvim-treesitter for Twig

Source: <https://www.lazyvim.org/extras/lang/twig>

Configures nvim-treesitter to ensure the Twig parser is installed for syntax highlighting.

```lua
opts = { ensure_installed = { "twig" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "twig" } },
}
```

--------------------------------

### Integrate fzf-lua for Project Navigation

Source: <https://www.lazyvim.org/extras/util/project>

Sets up fzf-lua as an optional plugin, providing a keybinding (<leader>fp) for project selection, similar to telescope.nvim.

```lua
opts = nil

```

```lua
{
  "ibhagwan/fzf-lua",
  optional = true,
  keys = {
    { "<leader>fp", pick, desc = "Projects" },
  },
}

```

--------------------------------

### Setup jdtls Keymaps and DAP Integration

Source: <https://www.lazyvim.org/extras/lang/java>

Configures keymaps for Java refactoring and testing actions using the 'which-key' plugin, and sets up the Java debugger adapter via nvim-dap. This snippet ensures that developers can easily perform common Java development tasks directly from Neovim.

```lua
-- Setup keymap and dap after the lsp is fully attached.
-- https://github.com/mfussenegger/nvim-jdtls#nvim-dap-configuration
-- https://neovim.io/doc/user/lsp.html#LspAttach
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "jdtls" then
      local wk = require("which-key")
      wk.add({
        {
          mode = "n",
          buffer = args.buf,
          { "<leader>cx", group = "extract" },
          { "<leader>cxv", require("jdtls").extract_variable_all, desc = "Extract Variable" },
          { "<leader>cxc", require("jdtls").extract_constant, desc = "Extract Constant" },
          { "<leader>cgs", require("jdtls").super_implementation, desc = "Goto Super" },
          { "<leader>cgS", require("jdtls.tests").goto_subjects, desc = "Goto Subjects" },
          { "<leader>co", require("jdtls").organize_imports, desc = "Organize Imports" },
        },
      })
      wk.add({
        {
          mode = "x",
          buffer = args.buf,
          { "<leader>cx", group = "extract" },
          {
            "<leader>cxm",
            [[<ESC><CMD>lua require('jdtls').extract_method(true)<CR>]],
            desc = "Extract Method",
          },
          {
            "<leader>cxv",
            [[<ESC><CMD>lua require('jdtls').extract_variable_all(true)<CR>]],
            desc = "Extract Variable",
          },
          {
            "<leader>cxc",
            [[<ESC><CMD>lua require('jdtls').extract_constant(true)<CR>]],
            desc = "Extract Constant",
          },
        },
      })

      if LazyVim.has("mason.nvim") then
        local mason_registry = require("mason-registry")
        if opts.dap and LazyVim.has("nvim-dap") and mason_registry.is_installed("java-debug-adapter") then
          -- custom init for Java debugger
          require("jdtls").setup_dap(opts.dap)
          if opts.dap_main then
            require("jdtls.dap").setup_dap_main_class_configs(opts.dap_main)
          end

          -- Java Test require Java debugger to work
          if opts.test and mason_registry.is_installed("java-test") then
            -- custom keymaps for Java test runner (not yet compatible with neotest)
            wk.add({
              {
                mode = "n",
                buffer = args.buf,
                { "<leader>t", group = "test" },
                {
                  "<leader>tt",
                  function()
                    require("jdtls.dap").test_class({
                      config_overrides = type(opts.test) ~= "boolean" and opts.test.config_overrides or nil,
                    })
                  end,
                  desc = "Run All Test",
                },
                {
                  "<leader>tr",
                  function()
                    require("jdtls.dap").test_nearest_method({
                      config_overrides = type(opts.test) ~= "boolean" and opts.test.config_overrides or nil,
                    })
                  end,
                  desc = "Run Nearest Test",
                },
              },
            })
          end
        end
      end
    end
  end,
})
```

--------------------------------

### Configure nvim-treesitter for Rest

Source: <https://www.lazyvim.org/extras/util/rest>

Configures nvim-treesitter to ensure that parsers for http and graphql are installed for proper syntax highlighting.

```lua
opts = {
  ensure_installed = { "http", "graphql" },
}
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = { "http", "graphql" },
  },
}
```

--------------------------------

### Configure Typst Preview

Source: <https://www.lazyvim.org/extras/lang/typst>

Configures typst-preview.nvim to use the tinymist binary and sets up keybindings for toggling the preview.

```lua
opts = { dependencies_bin = { tinymist = "tinymist", }, }
```

```lua
{ "chomosuke/typst-preview.nvim", cmd = { "TypstPreview", "TypstPreviewToggle", "TypstPreviewUpdate" }, keys = { { "<leader>cp", ft = "typst", "<cmd>TypstPreviewToggle<cr>", desc = "Toggle Typst Preview", }, }, opts = { dependencies_bin = { tinymist = "tinymist", }, }, }
```

--------------------------------

### Configure Formatting with conform.nvim for Go

Source: <https://www.lazyvim.org/extras/lang/go>

Sets up conform.nvim for formatting Go files, utilizing 'goimports' and 'gofumpt' as formatters.

```lua
opts = {
  formatters_by_ft = {
    go = { "goimports", "gofumpt" },
  },
}
```

```lua
{ "stevearc/conform.nvim", optional = true, opts = {
    formatters_by_ft = {
      go = { "goimports", "gofumpt" },
    },
  } }
```

--------------------------------

### Add a New Plugin

Source: <https://www.lazyvim.org/configuration/plugins>

To add a new plugin, create a file in lua/plugins/ and return a table containing the plugin spec. This example adds symbols-outline.nvim with a custom command and keybinding.

```lua
return {  
  {  
    "simrat39/symbols-outline.nvim",  
    cmd = "SymbolsOutline",  
    keys = { { "<leader>cs", "<cmd>SymbolsOutline<cr>", desc = "Symbols Outline" } },  
    opts = {  
      position = "right",  
    },  
  },  
}
```

--------------------------------

### Configure nvim-treesitter for Svelte

Source: <https://www.lazyvim.org/extras/lang/svelte>

Sets up nvim-treesitter to ensure the Svelte parser is installed. This enables syntax highlighting and code navigation for Svelte files.

```lua
opts = { ensure_installed = { "svelte" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "svelte" } },
}
```

--------------------------------

### Extend Plugin Dependencies and Configuration (nvim-cmp)

Source: <https://www.lazyvim.org/configuration/examples>

This example illustrates how to add dependencies to a plugin (`nvim-cmp`) and override its configuration using an `opts` function. It adds `cmp-emoji` as a dependency and includes it in the sources.

```lua
-- override nvim-cmp and add cmp-emoji
{
  "hrsh7th/nvim-cmp",
  dependencies = { "hrsh7th/cmp-emoji" },
  ---@param opts cmp.ConfigSchema
  opts = function(_, opts) 
    table.insert(opts.sources, { name = "emoji" })
  end,
}
```

--------------------------------

### Configure nvim-treesitter for Solidity

Source: <https://www.lazyvim.org/extras/lang/solidity>

This snippet configures the nvim-treesitter plugin to ensure the Solidity parser is installed. This is essential for accurate syntax highlighting and code analysis.

```lua
opts = { ensure_installed = { "solidity" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "solidity" } },
}
```

--------------------------------

### Configure nvim-treesitter for Python

Source: <https://www.lazyvim.org/extras/lang/python>

Ensures specific parsers for Python development are installed with nvim-treesitter. This includes parsers for 'ninja' and 'rst'.

```lua
opts = { ensure_installed = { "ninja", "rst" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "ninja", "rst" } },
}
```

--------------------------------

### Configure nvim-treesitter for Haskell

Source: <https://www.lazyvim.org/extras/lang/haskell>

Adds Haskell support to nvim-treesitter for improved syntax highlighting and parsing. This configuration ensures the 'haskell' parser is installed.

```lua
opts = { ensure_installed = { "haskell" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "haskell" } },
}
```

--------------------------------

### Implement vtsls MoveToRefactoring Logic

Source: <https://www.lazyvim.org/extras/lang/typescript/vtsls>

Custom setup function for vtsls that overrides the move-to-file refactoring command. It prompts the user to select a destination file or input a new path when performing refactoring operations.

```lua
setup = {
  vtsls = function(_, opts)
    Snacks.util.lsp.on({ name = "vtsls" }, function(buffer, client)
      client.commands["_typescript.moveToFileRefactoring"] = function(command, ctx)
        local action, uri, range = unpack(command.arguments)
        local fname = vim.uri_to_fname(uri)
        client:request("workspace/executeCommand", {
          command = "typescript.tsserverRequest",
          arguments = { "getMoveToRefactoringFileSuggestions", { file = fname } },
        }, function(_, result)
          local files = result.body.files
          vim.ui.select(files, { prompt = "Select move destination:" }, function(f)
            -- Handle selection logic
          end)
        end)
      end
    end)
  end
}
```

--------------------------------

### Configure mason.nvim for Haskell Language Server

Source: <https://www.lazyvim.org/extras/lang/haskell>

Ensures the Haskell Language Server (hls) is installed via mason.nvim. This provides essential language features like autocompletion, diagnostics, and go-to-definition.

```lua
opts = { ensure_installed = { "haskell-language-server" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "haskell-language-server" } },
}
```

--------------------------------

### Setup vim-dadbod-ui Plugin (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

Configuration for vim-dadbod-ui, providing a user interface for database operations. This snippet sets up keymaps, defines UI-specific global variables for customization (like data paths, Nerd Fonts, and nvim-notify integration), and disables auto-execution of queries on save by default.

```lua
{
  "kristijanhusak/vim-dadbod-ui",
  cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
  dependencies = "vim-dadbod",
  keys = {
    { "<leader>D", "<cmd>DBUIToggle<CR>", desc = "Toggle DBUI" },
  },
  init = function()
    local data_path = vim.fn.stdpath("data")

    vim.g.db_ui_auto_execute_table_helpers = 1
    vim.g.db_ui_save_location = data_path .. "/dadbod_ui"
    vim.g.db_ui_show_database_icon = true
    vim.g.db_ui_tmp_query_location = data_path .. "/dadbod_ui/tmp"
    vim.g.db_ui_use_nerd_fonts = true
    vim.g.db_ui_use_nvim_notify = true

    -- NOTE: The default behavior of auto-execution of queries on save is disabled
    -- this is useful when you have a big query that you don't want to run every time
    -- you save the file running those queries can crash neovim to run use the
    -- default keymap: <leader>S
    vim.g.db_ui_execute_on_save = false
  end,
}
```

--------------------------------

### Configure mason.nvim for Ansible

Source: <https://www.lazyvim.org/extras/lang/ansible>

Configures mason.nvim to ensure the ansible-lint tool is installed. This snippet provides both the options table and the full plugin specification.

```lua
opts = { ensure_installed = { "ansible-lint" } }
```

```lua
{ "mason-org/mason.nvim", opts = { ensure_installed = { "ansible-lint" } }, }
```

--------------------------------

### cmp-tabnine with blink.compat

Source: <https://www.lazyvim.org/extras/ai/tabnine>

Integrates the cmp-tabnine plugin alongside the blink.compat plugin. This configuration is useful for users who want to leverage Tabnine's completion capabilities within a setup that also utilizes blink.compat.

```lua
opts = nil
```

```lua
{ "tzachar/cmp-tabnine", "saghen/blink.compat" }
```

--------------------------------

### Configure nvim-lspconfig for R

Source: <https://www.lazyvim.org/extras/lang/r>

Sets up the R language server with specific root markers for project detection.

```lua
opts = {  
  servers = {  
    r_language_server = {  
      root_markers = { "DESCRIPTION", "NAMESPACE", ".Rbuildignore" },  
    },  
  },  
}  
```

```lua
{  
  "neovim/nvim-lspconfig",  
  opts = {  
    servers = {  
      r_language_server = {  
        root_markers = { "DESCRIPTION", "NAMESPACE", ".Rbuildignore" },  
      },  
    },  
  },  
}  
```

--------------------------------

### Extend nvim-treesitter configuration

Source: <https://www.lazyvim.org/extras/util/dot>

Extends nvim-treesitter functionality by adding custom filetype associations and dynamically registering languages based on installed tools.

```lua
opts = function(_, opts)  
  local function add(lang)  
    if type(opts.ensure_installed) == "table" then  
      table.insert(opts.ensure_installed, lang)  
    end  
  end  
  
  vim.filetype.add({
    extension = { rasi = "rasi", rofi = "rasi", wofi = "rasi" },
    filename = {
      ["vifmrc"] = "vim",
    },
    pattern = {
      [".*/waybar/config"] = "jsonc",
      [".*/mako/config"] = "dosini",
      [".*/kitty/.+%.conf"] = "kitty",
      [".*/hypr/.+%.conf"] = "hyprlang",
      ["%.env%.[%w_.-]+"] = "sh",
    },
  })
  vim.treesitter.language.register("bash", "kitty")
  
  add("git_config")
  
  if have("hypr") then
    add("hyprlang")
  end
  
  if have("fish") then
    add("fish")
  end
  
  if have("rofi") or have("wofi") then
    add("rasi")
  end
end
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    local function add(lang)
      if type(opts.ensure_installed) == "table" then
        table.insert(opts.ensure_installed, lang)
      end
    end
  
    vim.filetype.add({
      extension = { rasi = "rasi", rofi = "rasi", wofi = "rasi" },
      filename = {
        ["vifmrc"] = "vim",
      },
      pattern = {
        [".*/waybar/config"] = "jsonc",
        [".*/mako/config"] = "dosini",
        [".*/kitty/.+%.conf"] = "kitty",
        [".*/hypr/.+%.conf"] = "hyprlang",
        ["%.env%.[%w_.-]+"] = "sh",
      },
    })
    vim.treesitter.language.register("bash", "kitty")
  
    add("git_config")
  
    if have("hypr") then
      add("hyprlang")
    end
  
    if have("fish") then
      add("fish")
    end
  
    if have("rofi") or have("wofi") then
      add("rasi")
    end
  end,
}
```

--------------------------------

### Configure mason.nvim for PHP Tools

Source: <https://www.lazyvim.org/extras/lang/php>

Installs essential PHP development tools like 'phpcs' and 'php-cs-fixer' via mason.nvim. This ensures code quality and formatting tools are available.

```lua
opts = {
  ensure_installed = {
    "phpcs",
    "php-cs-fixer",
  },
}
```

```lua
{
  "mason-org/mason.nvim",
  opts = {
    ensure_installed = {
      "phpcs",
      "php-cs-fixer",
    },
  },
}
```

--------------------------------

### Configure Prisma with nvim-treesitter

Source: <https://www.lazyvim.org/extras/lang/prisma>

Configures nvim-treesitter to ensure the Prisma parser is installed. This enables syntax highlighting and code navigation for Prisma files.

```lua
opts = { ensure_installed = { "prisma" }, }
```

```lua
{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "prisma" }, }, }
```

--------------------------------

### Configure mason.nvim for Markdown tools

Source: <https://www.lazyvim.org/extras/lang/markdown>

Defines the ensure_installed list for mason.nvim to include markdownlint-cli2 and markdown-toc.

```lua
opts = { ensure_installed = { "markdownlint-cli2", "markdown-toc" } }
```

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "markdownlint-cli2", "markdown-toc" } },
}
```

--------------------------------

### Configure Neo-Tree Setup and Autocmds in Lua

Source: <https://www.lazyvim.org/extras/editor/neo-tree>

Sets up Neo-Tree with specific options and creates an autocommand for 'TermClose' events related to 'lazygit'. This ensures the git status source in Neo-Tree is refreshed when a lazygit terminal session closes.

```lua
{
  event = events.FILE_RENAMED,
  handler = on_move
},
})
require("neo-tree").setup(opts)
vim.api.nvim_create_autocmd("TermClose", {
  pattern = "*lazygit",
  callback = function()
    if package.loaded["neo-tree.sources.git_status"] then
      require("neo-tree.sources.git_status").refresh()
    end
  end,
})
end,
}
```

--------------------------------

### Configure nvim-treesitter for OCaml

Source: <https://www.lazyvim.org/extras/lang/ocaml>

Extends the nvim-treesitter configuration to include OCaml support. It ensures the OCaml parser is added to the list of installed languages.

```lua
opts = function(_, opts)  
  if type(opts.ensure_installed) == "table" then  
    vim.list_extend(opts.ensure_installed, { "ocaml" })  
  end  
end
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    if type(opts.ensure_installed) == "table" then
      vim.list_extend(opts.ensure_installed, { "ocaml" })
    end
  end,
}
```

--------------------------------

### Extend Treesitter Parsers List Dynamically

Source: <https://www.lazyvim.org/configuration/examples>

This example demonstrates how to extend the `ensure_installed` list for `nvim-treesitter` using a function within the `opts`. This approach avoids overwriting the default list when merging configurations.

```lua
-- since `vim.tbl_deep_extend`, can only merge tables and not lists, the code above
-- would overwrite `ensure_installed` with the new value.
-- If you'd rather extend the default config, use the code below instead:
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    -- add tsx and treesitter
    vim.list_extend(opts.ensure_installed, {
      "tsx",
      "typescript",
    })
  end,
}
```

--------------------------------

### Install and Configure outline.nvim Plugin

Source: <https://www.lazyvim.org/extras/editor/outline>

Defines the outline.nvim plugin configuration within LazyVim, including its keymap for toggling the outline and custom options. This snippet shows how to register the plugin and its associated command.

```lua
{  
  "hedyhli/outline.nvim",  
  keys = { { "<leader>cs", "<cmd>Outline<cr>", desc = "Toggle Outline" } },  
  cmd = "Outline",  
  opts = function()  
    local defaults = require("outline.config").defaults  
    local opts = {  
      symbols = {  
        icons = {},  
        filter = vim.deepcopy(LazyVim.config.kind_filter),  
      },  
      keymaps = {  
        up_and_jump = "<up>",  
        down_and_jump = "<down>",  
      },  
    }  
  
    for kind, symbol in pairs(defaults.symbols.icons) do  
      opts.symbols.icons[kind] = {  
        icon = LazyVim.config.icons.kinds[kind] or symbol.icon,  
        hl = symbol.hl,  
      }  
    end  
    return opts  
  end,  
}  

```

--------------------------------

### Install and Configure edgy.nvim Plugin for Outline Integration

Source: <https://www.lazyvim.org/extras/editor/outline>

Configures the optional edgy.nvim plugin to integrate with outline.nvim, adding a dedicated 'Outline' tab to the right sidebar. It includes a warning if edgy.nvim is loaded after outline.nvim, ensuring correct display order.

```lua
{  
  "folke/edgy.nvim",  
  optional = true,  
  opts = function(_, opts)  
    local edgy_idx = LazyVim.plugin.extra_idx("ui.edgy")  
    local symbols_idx = LazyVim.plugin.extra_idx("editor.outline")  
  
    if edgy_idx and edgy_idx > symbols_idx then  
      LazyVim.warn(  
        "The `edgy.nvim` extra must be **imported** before the `outline.nvim` extra to work properly.",  
        { title = "LazyVim" }  
      )  
    end  
  
    opts.right = opts.right or {}  
    table.insert(opts.right, {  
      title = "Outline",  
      ft = "Outline",  
      pinned = true,  
      open = "Outline",  
    })  
  end,  
}  

```

--------------------------------

### Configure nvim-lspconfig for Kotlin

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Sets up the Kotlin Language Server to provide IDE-like features such as autocompletion and diagnostics.

```lua
opts = {
  servers = {
    kotlin_language_server = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      kotlin_language_server = {},
    },
  },
}
```

--------------------------------

### Extend Treesitter Parsers Configuration

Source: <https://www.lazyvim.org/configuration/examples>

Shows how to add more parsers to `nvim-treesitter`. The `ensure_installed` option is used to specify the list of parsers to be installed and managed by treesitter.

```lua
-- add more treesitter parsers
{
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "bash",
      "html",
      "javascript",
      "json",
      "lua",
      "markdown",
      "markdown_inline",
      "python",
      "query",
      "regex",
      "tsx",
      "typescript",
      "vim",
      "yaml",
    },
  },
}
```

--------------------------------

### Configure Erlang Treesitter Parser

Source: <https://www.lazyvim.org/extras/lang/erlang>

Ensures the Erlang parser is installed for syntax highlighting via nvim-treesitter. Includes both the options table and the full plugin specification.

```lua
opts = { ensure_installed = { "erlang" } }
```

```lua
{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "erlang" } }, }
```

--------------------------------

### Integrate clangd_extensions.nvim with nvim-cmp

Source: <https://www.lazyvim.org/extras/lang/clangd>

This configuration integrates clangd_extensions.nvim with the nvim-cmp autocompletion plugin by adding custom comparators for sorting completion items. This is an optional setup.

```lua
opts = function(_, opts)
  opts.sorting = opts.sorting or {}
  opts.sorting.comparators = opts.sorting.comparators or {}
  table.insert(opts.sorting.comparators, 1, require("clangd_extensions.cmp_scores"))
end
```

```lua
{
  "hrsh7th/nvim-cmp",
  optional = true,
  opts = function(_, opts)
    opts.sorting = opts.sorting or {}
    opts.sorting.comparators = opts.sorting.comparators or {}
    table.insert(opts.sorting.comparators, 1, require("clangd_extensions.cmp_scores"))
  end,
}
```

--------------------------------

### Configure nvim-treesitter for CMake

Source: <https://www.lazyvim.org/extras/lang/cmake>

Ensures the 'cmake' parser is installed for nvim-treesitter, enabling syntax highlighting and other tree-sitter based features for CMake files.

```lua
opts = { ensure_installed = { "cmake" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "cmake" } },
}
```

--------------------------------

### Configure nvim-lspconfig to avoid HLS conflict

Source: <https://www.lazyvim.org/extras/lang/haskell>

Configures nvim-lspconfig to prevent it from automatically starting the Haskell Language Server (HLS), as this can conflict with haskell-tools.nvim.

```lua
opts = {
  setup = {
    hls = function()
      return true
    end,
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    setup = {
      hls = function()
        return true
      end,
    },
  },
}
```

--------------------------------

### Configure nvim-treesitter for Clojure

Source: <https://www.lazyvim.org/extras/lang/clojure>

This snippet configures the nvim-treesitter plugin to ensure Clojure and related languages are installed for enhanced syntax parsing and highlighting.

```lua
opts = { ensure_installed = { "clojure" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "clojure" } },
}
```

--------------------------------

### Configure LSP Keybindings with Snacks

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

Configures LSP-related keybindings using Snacks.nvim pickers for navigation and symbol lookup. This setup applies to all servers and includes checks for specific LSP capabilities.

```lua
opts = {
  servers = {
    ["*"] = {
      keys = {
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition", has = "definition" },
        { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
        { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
        { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
        { "<leader>ss", function() Snacks.picker.lsp_symbols({ filter = LazyVim.config.kind_filter }) end, desc = "LSP Symbols", has = "documentSymbol" },
        { "<leader>sS", function() Snacks.picker.lsp_workspace_symbols({ filter = LazyVim.config.kind_filter }) end, desc = "LSP Workspace Symbols", has = "workspace/symbols" },
        { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming", has = "callHierarchy/incomingCalls" },
        { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing", has = "callHierarchy/outgoingCalls" },
      },
    },
  },
}
```

--------------------------------

### LazyVim File Structure Overview

Source: <https://www.lazyvim.org/configuration>

Illustrates the typical directory structure for LazyVim configuration. Custom plugins should be placed in `lua/plugins/` and will be automatically loaded.

```text
~/.config/nvim  
├── lua  
│   ├── config  
│   │   ├── autocmds.lua  
│   │   ├── keymaps.lua  
│   │   ├── lazy.lua  
│   │   └── options.lua  
│   └── plugins  
│       ├── spec1.lua  
│       ├── **  
│       └── spec2.lua  
└── init.lua  

```

--------------------------------

### Configure cmp-mini-snippets Plugin (Lua)

Source: <https://www.lazyvim.org/extras/coding/mini-snippets>

This Lua configuration snippet shows how to include the `cmp-mini-snippets` plugin in your LazyVim setup. It's a simple addition to your plugin list.

```lua
opts = nil

```

```lua
{
  "abeldekat/cmp-mini-snippets"
}

```

--------------------------------

### Configure clangd_extensions.nvim for AST and Inlay Hints

Source: <https://www.lazyvim.org/extras/lang/clangd>

This configuration enables and customizes clangd_extensions.nvim, which provides advanced features like inlay hints and Abstract Syntax Tree (AST) visualization. It requires codicons for icon display.

```lua
opts = {
  inlay_hints = {
    inline = false,
  },
  ast = {
    --These require codicons (https://github.com/microsoft/vscode-codicons)
    role_icons = {
      type = "",
      declaration = "",
      expression = "",
      specifier = "",
      statement = "",
      ["template argument"] = "",
    },
    kind_icons = {
      Compound = "",
      Recovery = "",
      TranslationUnit = "",
      PackExpansion = "",
      TemplateTypeParm = "",
      TemplateTemplateParm = "",
      TemplateParamObject = "",
    },
  },
}
```

```lua
{
  "p00f/clangd_extensions.nvim",
  ft = { "c", "cpp", "objc", "objcpp" },
  opts = {
    inlay_hints = {
      inline = false,
    },
    ast = {
      --These require codicons (https://github.com/microsoft/vscode-codicons)
      role_icons = {
        type = "",
        declaration = "",
        expression = "",
        specifier = "",
        statement = "",
        ["template argument"] = "",
      },
      kind_icons = {
        Compound = "",
        Recovery = "",
        TranslationUnit = "",
        PackExpansion = "",
        TemplateTypeParm = "",
        TemplateTemplateParm = "",
        TemplateParamObject = "",
      },
    },
  },
}
```

--------------------------------

### Integrate telescope.nvim for Project Navigation

Source: <https://www.lazyvim.org/extras/util/project>

Configures telescope.nvim as an optional plugin, adding a keybinding (<leader>fp) to access project selection functionality.

```lua
opts = nil

```

```lua
{
  "nvim-telescope/telescope.nvim",
  optional = true,
  keys = {
    { "<leader>fp", pick, desc = "Projects" },
  },
}

```

--------------------------------

### Configure LuaSnip for Snippet Management

Source: <https://www.lazyvim.org/extras/lang/haskell>

Installs and configures LuaSnip, a powerful snippet engine for Neovim. This is a dependency for many snippet plugins, including haskell-snippets.nvim.

```lua
opts = nil
```

```lua
{ "L3MON4D3/LuaSnip" }
```

--------------------------------

### Configure Lua Language Server (lua_ls) in LazyVim

Source: <https://www.lazyvim.org/plugins/lsp>

Sets up the lua-language-server with specific configurations for workspace, code lens, completion, and hints. It disables installation via mason by default and allows for custom keymaps.

```lua
lua_ls = {
  -- mason = false, -- set to false if you don't want this server to be installed with mason
  -- Use this to add any additional keymaps
  -- for specific lsp servers
  -- ---@type LazyKeysSpec[]
  -- keys = {},
  settings = {
    Lua = {
      workspace = {
        checkThirdParty = false,
      },
      codeLens = {
        enable = true,
      },
      completion = {
        callSnippet = "Replace",
      },
      doc = {
        privateName = {"^_"},
      },
      hint = {
        enable = true,
        setType = false,
        paramType = true,
        paramName = "Disable",
        semicolon = "Disable",
        arrayIndex = "Disable",
      },
    },
  },
}
```

--------------------------------

### Configure nvim-treesitter for C/C++

Source: <https://www.lazyvim.org/extras/lang/clangd>

This snippet configures the nvim-treesitter plugin to ensure C/C++ language parsing is installed. It's a prerequisite for many code analysis features.

```lua
opts = { ensure_installed = { "cpp" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "cpp" } },
}
```

--------------------------------

### Configure CopilotChat.nvim Options

Source: <https://www.lazyvim.org/extras/ai/copilot-chat>

Sets up the default options for CopilotChat.nvim, including user headers and window width. It dynamically determines the user's name for the header.

```lua
opts = function()  
  local user = vim.env.USER or "User"  
  user = user:sub(1, 1):upper() .. user:sub(2)  
  return {  
    auto_insert_mode = true,  
    headers = {  
      user = "  " .. user .. " ",  
      assistant = "  Copilot ",  
      tool = "󰊳  Tool ",  
    },  
    window = {  
      width = 0.4,  
    },  
  }  
end  

```

--------------------------------

### Full Neotest Plugin Specification

Source: <https://www.lazyvim.org/extras/test/core>

A complete lazy.nvim plugin specification for Neotest, including dependencies, setup logic for adapters, diagnostic formatting, and keybindings for test execution.

```lua
{
  "nvim-neotest/neotest",
  dependencies = { "nvim-neotest/nvim-nio" },
  opts = {
    adapters = {},
    status = { virtual_text = true },
    output = { open_on_run = true },
    quickfix = {
      open = function()
        if LazyVim.has("trouble.nvim") then
          require("trouble").open({ mode = "quickfix", focus = false })
        else
          vim.cmd("copen")
        end
      end,
    },
  },
  config = function(_, opts)
    local neotest_ns = vim.api.nvim_create_namespace("neotest")
    vim.diagnostic.config({
      virtual_text = {
        format = function(diagnostic)
          local message = diagnostic.message:gsub("\n", " "):gsub("\t", " "):gsub("%s+", " "):gsub("^%s+", "")
          return message
        end,
      },
    }, neotest_ns)

    if LazyVim.has("trouble.nvim") then
      opts.consumers = opts.consumers or {}
      opts.consumers.trouble = function(client)
        client.listeners.results = function(adapter_id, results, partial)
          if partial then return end
          local tree = assert(client:get_position(nil, { adapter = adapter_id }))
          local failed = 0
          for pos_id, result in pairs(results) do
            if result.status == "failed" and tree:get_key(pos_id) then failed = failed + 1 end
          end
          vim.schedule(function()
            local trouble = require("trouble")
            if trouble.is_open() then
              trouble.refresh()
              if failed == 0 then trouble.close() end
            end
          end)
          return {}
        end
      end
    end

    if opts.adapters then
      local adapters = {}
      for name, config in pairs(opts.adapters or {}) do
        if type(name) == "number" then
          if type(config) == "string" then config = require(config) end
          adapters[#adapters + 1] = config
        elseif config ~= false then
          local adapter = require(name)
          if type(config) == "table" and not vim.tbl_isempty(config) then
            local meta = getmetatable(adapter)
            if adapter.setup then adapter.setup(config)
            elseif adapter.adapter then adapter.adapter(config); adapter = adapter.adapter
            elseif meta and meta.__call then adapter = adapter(config)
            else error("Adapter " .. name .. " does not support setup") end
          end
          adapters[#adapters + 1] = adapter
        end
      end
      opts.adapters = adapters
    end
    require("neotest").setup(opts)
  end,
  keys = {
    {"<leader>t", "", desc = "+test"},
    { "<leader>ta", function() require("neotest").run.attach() end, desc = "Attach to Test (Neotest)" },
    { "<leader>tt", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run File (Neotest)" },
    { "<leader>tT", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Run All Test Files (Neotest)" },
    { "<leader>tr", function() require("neotest").run.run() end, desc = "Run Nearest (Neotest)" },
  }
}
```

--------------------------------

### Configure bufferline.nvim with Catppuccin Integration

Source: <https://www.lazyvim.org/plugins/colorscheme>

This snippet shows how to optionally integrate bufferline.nvim with the Catppuccin colorscheme. It defines a function that applies Catppuccin's bufferline highlights if the current colorscheme is Catppuccin. This requires both plugins to be installed.

```lua
opts = function(_, opts)
  if (vim.g.colors_name or ""):find("catppuccin") then
    opts.highlights = require("catppuccin.special.bufferline").get_theme()
  end
end
```

```lua
{
  "akinsho/bufferline.nvim",
  optional = true,
  opts = function(_, opts)
    if (vim.g.colors_name or ""):find("catppuccin") then
      opts.highlights = require("catppuccin.special.bufferline").get_theme()
    end
  end,
}
```

--------------------------------

### Configure nvim-lspconfig for Angular Language Server

Source: <https://www.lazyvim.org/extras/lang/angular>

Sets up the angularls LSP server and includes a workaround to disable the rename provider to prevent duplicate rename UI prompts.

```lua
opts = {  
  servers = {  
    angularls = {},  
  },  
  setup = {  
    angularls = function()  
      Snacks.util.lsp.on({ name = "angularls" }, function(_, client)  
        --HACK: disable angular renaming capability due to duplicate rename popping up  
        client.server_capabilities.renameProvider = false  
      end)  
    end,  
  },  
}
```

```lua
{  
  "neovim/nvim-lspconfig",  
  opts = {  
    servers = {  
      angularls = {},  
    },  
    setup = {  
      angularls = function()  
        Snacks.util.lsp.on({ name = "angularls" }, function(_, client)  
          --HACK: disable angular renaming capability due to duplicate rename popping up  
          client.server_capabilities.renameProvider = false  
        end)  
      end,  
    },  
  },  
}
```

--------------------------------

### Configure nvim-dap for Haskell Debugging (Optional)

Source: <https://www.lazyvim.org/extras/lang/haskell>

Sets up nvim-dap, the debugging adapter interface for Neovim, with optional support for Haskell debugging. It ensures the Haskell debug adapter is installed via mason.nvim.

```lua
opts = nil
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  dependencies = {
    {
      "mason-org/mason.nvim",
      opts = { ensure_installed = { "haskell-debug-adapter" } },
    },
  },
}
```

--------------------------------

### Setup vim-dadbod-completion Plugin (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

Configuration for vim-dadbod-completion, enhancing SQL autocompletion. It integrates with Neovim's cmp plugin to add the 'vim-dadbod-completion' source for SQL file types. It dynamically adds the completion source if the 'coding.nvim-cmp' extra is available.

```lua
{
  "kristijanhusak/vim-dadbod-completion",
  dependencies = "vim-dadbod",
  ft = sql_ft,
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = sql_ft,
      callback = function()
        if LazyVim.has_extra("coding.nvim-cmp") then
          local cmp = require("cmp")

          -- global sources
          --@param source cmp.SourceConfig
          local sources = vim.tbl_map(function(source)
            return { name = source.name }
          end, cmp.get_config().sources)

          -- add vim-dadbod-completion source
          table.insert(sources, { name = "vim-dadbod-completion" })

          -- update sources for the current buffer
          cmp.setup.buffer({ sources = sources })
        end
      end,
    })
  end,
}
```

--------------------------------

### Configure nvim-treesitter for Helm

Source: <https://www.lazyvim.org/extras/lang/helm>

Configures nvim-treesitter to ensure the Helm parser is installed, enabling syntax highlighting and advanced code navigation for Helm files.

```lua
opts = { ensure_installed = { "helm" } }
{ "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "helm" } } }
```

--------------------------------

### Configure Zig Treesitter Support

Source: <https://www.lazyvim.org/extras/lang/zig>

Configures nvim-treesitter to ensure the Zig language parser is installed. This enables syntax highlighting and code navigation for Zig files.

```lua
opts = { ensure_installed = { "zig" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "zig" } },
}
```

--------------------------------

### Enable Indent-Blankline Plugin

Source: <https://www.lazyvim.org/news>

This configuration snippet shows how to enable the `indent-blankline.nvim` plugin using the `indent-blankline` extra. This is an option for users who prefer this specific plugin for indent guides over the default `snacks.indent`.

```lua
-- To use indent-blankline.nvim instead of snacks.indent, enable the 'indent-blankline' extra
```

--------------------------------

### Configure nvim-treesitter for Vue and CSS

Source: <https://www.lazyvim.org/extras/lang/vue>

This snippet configures the nvim-treesitter plugin to ensure that the parsers for Vue and CSS are installed. This is essential for syntax highlighting and code analysis.

```lua
opts = { ensure_installed = { "vue", "css" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "vue", "css" } },
}
```

--------------------------------

### Configure conform.nvim for Ruby Formatting

Source: <https://www.lazyvim.org/extras/lang/ruby>

Sets up formatters for Ruby and ERB files using conform.nvim.

```lua
opts = {
  formatters_by_ft = {
    ruby = { formatter },
    eruby = { "erb_format" },
  },
}

{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      ruby = { formatter },
      eruby = { "erb_format" },
    },
  },
}
```

--------------------------------

### Configure Tsgo LSP with nvim-lspconfig (Lua)

Source: <https://www.lazyvim.org/extras/lang/typescript/tsgo>

This snippet shows how to configure the Tsgo language server within nvim-lspconfig for LazyVim. It specifies server settings, including inlay hints for TypeScript and defines the associated filetypes. Ensure the server is installed via mason.

```lua
opts = {
  -- make sure mason installs the server
  servers = {
    ---@type lspconfig.settings.tsgo
    tsgo = {
      -- explicitly add default filetypes, so that we can extend
      -- them in related extras
      filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
      },
      settings = {
        typescript = {
          inlayHints = {
            parameterNames = {
              enabled = "literals",
              suppressWhenArgumentMatchesName = true,
            },
            parameterTypes = { enabled = true },
            variableTypes = { enabled = true },
            propertyDeclarationTypes = { enabled = true },
            functionLikeReturnTypes = { enabled = false },
            enumMemberValues = { enabled = true },
          },
        },
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    -- make sure mason installs the server
    servers = {
      ---@type lspconfig.settings.tsgo
      tsgo = {
        -- explicitly add default filetypes, so that we can extend
        -- them in related extras
        filetypes = {
          "javascript",
          "javascriptreact",
          "javascript.jsx",
          "typescript",
          "typescriptreact",
          "typescript.tsx",
        },
        settings = {
          typescript = {
            inlayHints = {
              parameterNames = {
                enabled = "literals",
                suppressWhenArgumentMatchesName = true,
              },
              parameterTypes = { enabled = true },
              variableTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              functionLikeReturnTypes = { enabled = false },
              enumMemberValues = { enabled = true },
            },
          },
        },
      },
    },
  },
}
```

--------------------------------

### Full mini.files Plugin Specification

Source: <https://www.lazyvim.org/extras/editor/mini-files>

A complete LazyVim plugin specification for mini.files. It includes the setup configuration, custom keybindings for opening the explorer, and autocommands for advanced features like toggling dotfiles, changing the working directory, and window splitting.

```lua
{
  "nvim-mini/mini.files",
  opts = {
    windows = {
      preview = true,
      width_focus = 30,
      width_preview = 30,
    },
    options = {
      use_as_default_explorer = false,
    },
  },
  keys = {
    {
      "<leader>fm",
      function()
        require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
      end,
      desc = "Open mini.files (Directory of Current File)",
    },
    {
      "<leader>fM",
      function()
        require("mini.files").open(vim.uv.cwd(), true)
      end,
      desc = "Open mini.files (cwd)",
    },
  },
  config = function(_, opts)
    require("mini.files").setup(opts)

    local show_dotfiles = true
    local filter_show = function(fs_entry)
      return true
    end
    local filter_hide = function(fs_entry)
      return not vim.startswith(fs_entry.name, ".")
    end

    local toggle_dotfiles = function()
      show_dotfiles = not show_dotfiles
      local new_filter = show_dotfiles and filter_show or filter_hide
      require("mini.files").refresh({ content = { filter = new_filter } })
    end

    local map_split = function(buf_id, lhs, direction, close_on_file)
      local rhs = function()
        local new_target_window
        local cur_target_window = require("mini.files").get_explorer_state().target_window
        if cur_target_window ~= nil then
          vim.api.nvim_win_call(cur_target_window, function()
            vim.cmd("belowright " .. direction .. " split")
            new_target_window = vim.api.nvim_get_current_win()
          end)

          require("mini.files").set_target_window(new_target_window)
          require("mini.files").go_in({ close_on_file = close_on_file })
        end
      end

      local desc = "Open in " .. direction .. " split"
      if close_on_file then
        desc = desc .. " and close"
      end
      vim.keymap.set("n", lhs, rhs, { buffer = buf_id, desc = desc })
    end

    local files_set_cwd = function()
      local cur_entry_path = MiniFiles.get_fs_entry().path
      local cur_directory = vim.fs.dirname(cur_entry_path)
      if cur_directory ~= nil then
        vim.fn.chdir(cur_directory)
      end
    end

    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesBufferCreate",
      callback = function(args)
        local buf_id = args.data.buf_id

        vim.keymap.set(
          "n",
          opts.mappings and opts.mappings.toggle_hidden or "g.",
          toggle_dotfiles,
          { buffer = buf_id, desc = "Toggle hidden files" }
        )

        vim.keymap.set(
          "n",
          opts.mappings and opts.mappings.change_cwd or "gc",
          files_set_cwd,
          { buffer = args.data.buf_id, desc = "Set cwd" }
        )

        map_split(buf_id, opts.mappings and opts.mappings.go_in_horizontal or "<C-w>s", "horizontal", false)
        map_split(buf_id, opts.mappings and opts.mappings.go_in_vertical or "<C-w>v", "vertical", false)
        map_split(buf_id, opts.mappings and opts.mappings.go_in_horizontal_plus or "<C-w>S", "horizontal", true)
        map_split(buf_id, opts.mappings and opts.mappings.go_in_vertical_plus or "<C-w>V", "vertical", true)
      end,
    })

    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesActionRename",
      callback = function(event)
        Snacks.rename.on_rename_file(event.data.from, event.data.to)
      end,
    })
  end,
}
```

--------------------------------

### Full bufferline.nvim Plugin Specification

Source: <https://www.lazyvim.org/plugins/ui>

The complete LazyVim plugin specification for bufferline.nvim, including keybindings for buffer navigation, plugin options, and setup logic with session restoration handling.

```lua
{
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle Pin" },
    { "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Delete Non-Pinned Buffers" },
    { "<leader>br", "<Cmd>BufferLineCloseRight<CR>", desc = "Delete Buffers to the Right" },
    { "<leader>bl", "<Cmd>BufferLineCloseLeft<CR>", desc = "Delete Buffers to the Left" },
    { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
    { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
    { "[b", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
    { "]b", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
    { "[B", "<cmd>BufferLineMovePrev<cr>", desc = "Move buffer prev" },
    { "]B", "<cmd>BufferLineMoveNext<cr>", desc = "Move buffer next" },
    { "<leader>bj", "<cmd>BufferLinePick<cr>", desc = "Pick Buffer" },
  },
  opts = {
    options = {
      close_command = function(n) Snacks.bufdelete(n) end,
      right_mouse_command = function(n) Snacks.bufdelete(n) end,
      diagnostics = "nvim_lsp",
      always_show_bufferline = false,
      diagnostics_indicator = function(_, _, diag) 
        local icons = LazyVim.config.icons.diagnostics 
        local ret = (diag.error and icons.Error .. diag.error .. " " or "") .. (diag.warning and icons.Warn .. diag.warning or "") 
        return vim.trim(ret) 
      end,
      offsets = {
        { filetype = "neo-tree", text = "Neo-tree", highlight = "Directory", text_align = "left" },
        { filetype = "snacks_layout_box" },
      },
      get_element_icon = function(opts) return LazyVim.config.icons.ft[opts.filetype] end,
    },
  },
  config = function(_, opts)
    require("bufferline").setup(opts)
    vim.api.nvim_create_autocmd({ "BufAdd", "BufDelete" }, {
      callback = function() vim.schedule(function() pcall(nvim_bufferline) end) end,
    })
  end,
}
```

--------------------------------

### Configure Nvim-cmp with Coding.nvim-cmp Extra

Source: <https://www.lazyvim.org/news>

This configuration demonstrates enabling the `coding.nvim-cmp` extra to use `nvim-cmp` as a replacement for `blink.cmp`. This allows users to switch back to the `nvim-cmp` plugin for autocompletion.

```lua
-- To use nvim-cmp instead of blink.cmp, enable the 'coding.nvim-cmp' extra
```

--------------------------------

### Full specification for refactoring.nvim

Source: <https://www.lazyvim.org/extras/editor/refactoring>

Provides the complete LazyVim plugin specification for refactoring.nvim, including event triggers, dependencies, keybindings for refactoring operations, and setup logic.

```lua
{
  "ThePrimeagen/refactoring.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  keys = {
    { "<leader>r", "", desc = "+refactor", mode = { "n", "x" } },
    { "<leader>rs", pick, mode = { "n", "x" }, desc = "Refactor" },
    { "<leader>ri", function() return require("refactoring").refactor("Inline Variable") end, mode = { "n", "x" }, desc = "Inline Variable", expr = true },
    { "<leader>rb", function() return require("refactoring").refactor("Extract Block") end, mode = { "n", "x" }, desc = "Extract Block", expr = true },
    { "<leader>rf", function() return require("refactoring").refactor("Extract Block To File") end, mode = { "n", "x" }, desc = "Extract Block To File", expr = true },
    { "<leader>rP", function() require("refactoring").debug.printf({ below = false }) end, desc = "Debug Print" },
    { "<leader>rp", function() require("refactoring").debug.print_var({ normal = true }) end, mode = { "n", "x" }, desc = "Debug Print Variable" },
    { "<leader>rc", function() require("refactoring").debug.cleanup({}) end, desc = "Debug Cleanup" },
    { "<leader>rf", function() return require("refactoring").refactor("Extract Function") end, mode = { "n", "x" }, desc = "Extract Function", expr = true },
    { "<leader>rF", function() return require("refactoring").refactor("Extract Function To File") end, mode = { "n", "x" }, desc = "Extract Function To File", expr = true },
    { "<leader>rx", function() return require("refactoring").refactor("Extract Variable") end, mode = { "n", "x" }, desc = "Extract Variable", expr = true }
  },
  config = function(_, opts)
    require("refactoring").setup(opts)
    if LazyVim.has("telescope.nvim") then
      LazyVim.on_load("telescope.nvim", function()
        require("telescope").load_extension("refactoring")
      end)
    end
  end
}
```

--------------------------------

### Configure nvim-treesitter for BibTeX and LaTeX

Source: <https://www.lazyvim.org/extras/lang/tex>

This snippet configures the nvim-treesitter plugin to ensure 'bibtex' and 'latex' are installed and highlights are enabled. It modifies the 'ensure_installed' and 'highlight.disable' options within the treesitter configuration.

```lua
opts = function(_, opts) 
  opts.highlight = opts.highlight or {} 
  if type(opts.ensure_installed) == "table" then 
    vim.list_extend(opts.ensure_installed, { "bibtex", "latex" })
  end 
  if type(opts.highlight.disable) == "table" then 
    vim.list_extend(opts.highlight.disable, { "latex" })
  else 
    opts.highlight.disable = { "latex" }
  end 
end
```

```lua
{ 
  "nvim-treesitter/nvim-treesitter", 
  opts = function(_, opts) 
    opts.highlight = opts.highlight or {} 
    if type(opts.ensure_installed) == "table" then 
      vim.list_extend(opts.ensure_installed, { "bibtex", "latex" })
    end 
    if type(opts.highlight.disable) == "table" then 
      vim.list_extend(opts.highlight.disable, { "latex" })
    else 
      opts.highlight.disable = { "latex" }
    end 
  end, 
}
```

--------------------------------

### Configure nvim-treesitter for Gleam

Source: <https://www.lazyvim.org/extras/lang/gleam>

This snippet configures the nvim-treesitter plugin to ensure the 'gleam' parser is installed. This is essential for syntax highlighting and other tree-sitter based features for Gleam code.

```lua
opts = { ensure_installed = { "gleam" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "gleam" } },
}
```

--------------------------------

### Configure nvim-treesitter for Julia

Source: <https://www.lazyvim.org/extras/lang/julia>

This snippet configures the nvim-treesitter plugin to ensure the Julia parser is installed. It's a prerequisite for syntax highlighting and other language-aware features for Julia files.

```lua
opts = { ensure_installed = { "julia" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "julia" } },
}
```

--------------------------------

### Configure nvim-lspconfig for Nix with nil-ls

Source: <https://www.lazyvim.org/extras/lang/nix>

Sets up the Nix language server using nil-ls via nvim-lspconfig. This enables language intelligence features such as diagnostics, autocompletion, and go-to-definition for Nix files.

```lua
opts = {
  servers = {
    nil_ls = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      nil_ls = {},
    },
  },
}
```

--------------------------------

### LazyVim Plugin Configuration for mini.surround

Source: <https://www.lazyvim.org/extras/coding/mini-surround>

This Lua code snippet demonstrates how to configure the 'nvim-mini/mini.surround' plugin within a LazyVim setup. It dynamically sets up key mappings based on user-defined options and integrates with the LazyVim plugin manager.

```lua
{
  "nvim-mini/mini.surround",
  keys = function(_, keys)
    -- Populate the keys based on the user's options
    local opts = LazyVim.opts("mini.surround")
    local mappings = {
      { opts.mappings.add, desc = "Add Surrounding", mode = { "n", "x" } },
      { opts.mappings.delete, desc = "Delete Surrounding" },
      { opts.mappings.find, desc = "Find Right Surrounding" },
      { opts.mappings.find_left, desc = "Find Left Surrounding" },
      { opts.mappings.highlight, desc = "Highlight Surrounding" },
      { opts.mappings.replace, desc = "Replace Surrounding" },
      { opts.mappings.update_n_lines, desc = "Update `MiniSurround.config.n_lines`" },
    }
    mappings = vim.tbl_filter(function(m) 
      return m[1] and #m[1] > 0 
    end, mappings)
    return vim.list_extend(mappings, keys)
  end,
  opts = {
    mappings = {
      add = "gsa", -- Add surrounding in Normal and Visual modes
      delete = "gsd", -- Delete surrounding
      find = "gsf", -- Find surrounding (to the right)
      find_left = "gsF", -- Find surrounding (to the left)
      highlight = "gsh", -- Highlight surrounding
      replace = "gsr", -- Replace surrounding
      update_n_lines = "gsn", -- Update `n_lines`
    },
  },
}
```

--------------------------------

### Initialize which-key.nvim

Source: <https://www.lazyvim.org/extras/lang/java>

Basic initialization and plugin declaration for which-key.nvim within the LazyVim plugin manager.

```lua
opts = nil
```

```lua
{ "folke/which-key.nvim" }
```

--------------------------------

### Configure nvim-treesitter for Thrift

Source: <https://www.lazyvim.org/extras/lang/thrift>

This snippet configures the nvim-treesitter plugin to ensure the Thrift parser is installed. This is essential for syntax highlighting and other code analysis features provided by treesitter.

```lua
opts = { ensure_installed = { "thrift" } }
```

```lua
{
  "nvim-treesitter",
  opts = { ensure_installed = { "thrift" } },
}
```

--------------------------------

### LazyVim Plugin Setup for which-key.nvim

Source: <https://www.lazyvim.org/plugins/editor>

This Lua configuration sets up the 'folke/which-key.nvim' plugin within a LazyVim environment. It defines plugin options, including presets and a detailed specification for keybindings, and registers custom keymaps for showing keybinding information. The 'config' function ensures the plugin is properly initialized with the provided options.

```lua
{
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts_extend = { "spec" },
  opts = {
    preset = "helix",
    defaults = {},
    spec = {
      {
        mode = { "n", "x" },
        { "<leader><tab>", group = "tabs" },
        { "<leader>c", group = "code" },
        { "<leader>d", group = "debug" },
        { "<leader>dp", group = "profiler" },
        { "<leader>f", group = "file/find" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>q", group = "quit/session" },
        { "<leader>s", group = "search" },
        { "<leader>u", group = "ui" },
        { "<leader>x", group = "diagnostics/quickfix" },
        { "[", group = "prev" },
        { "]", group = "next" },
        { "g", group = "goto" },
        { "gs", group = "surround" },
        { "z", group = "fold" },
        {
          "<leader>b",
          group = "buffer",
          expand = function()
            return require("which-key.extras").expand.buf()
          end,
        },
        {
          "<leader>w",
          group = "windows",
          proxy = "<c-w>",
          expand = function()
            return require("which-key.extras").expand.win()
          end,
        },
        -- better descriptions
      },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Keymaps (which-key)",
    },
    {
      "<c-w><space>",
      function()
        require("which-key").show({ keys = "<c-w>", loop = true })
      end,
      desc = "Window Hydra Mode (which-key)",
    },
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
    if not vim.tbl_isempty(opts.defaults) then
      LazyVim.warn("which-key: opts.defaults is deprecated. Please use opts.spec instead.")
      wk.register(opts.defaults)
    end
  end,
}
```

--------------------------------

### LazyVim Plugin Setup for blink.cmp

Source: <https://www.lazyvim.org/extras/coding/blink>

This Lua code configures the blink.cmp plugin within the LazyVim framework. It specifies the plugin's source, version handling, build process, and dependencies. It also extends default options and defines a configuration function to customize behavior, including snippet expansion and compat source integration.

```lua
{
  "saghen/blink.cmp",
  version = not vim.g.lazyvim_blink_main and "*",
  build = vim.g.lazyvim_blink_main and "cargo build --release",
  opts_extend = {
    "sources.completion.enabled_providers",
    "sources.compat",
    "sources.default",
  },
  dependencies = {
    "rafamadriz/friendly-snippets",
    -- add blink.compat to dependencies
    {
      "saghen/blink.compat",
      optional = true, -- make optional so it's only enabled if any extras need it
      opts = {},
      version = not vim.g.lazyvim_blink_main and "*",
    },
  },
  event = { "InsertEnter", "CmdlineEnter" },

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    snippets = {
      preset = "default",
    },

    appearance = {
      -- sets the fallback highlight groups to nvim-cmp's highlight groups
      -- useful for when your theme doesn't support blink.cmp
      -- will be removed in a future release, assuming themes add support
      use_nvim_cmp_as_default = false,
      -- set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
      -- adjusts spacing to ensure icons are aligned
      nerd_font_variant = "mono",
    },

    completion = {
      accept = {
        -- experimental auto-brackets support
        auto_brackets = {
          enabled = true,
        },
      },
      menu = {
        draw = {
          treesitter = { "lsp" },
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
      ghost_text = {
        enabled = vim.g.ai_cmp,
      },
    },

    -- experimental signature help support
    -- signature = { enabled = true },

    sources = {
      -- adding any nvim-cmp sources here will enable them
      -- with blink.compat
      compat = {},
      default = { "lsp", "path", "snippets", "buffer" },
    },

    cmdline = {
      enabled = true,
      keymap = {
        preset = "cmdline",
        ["<Right>"] = false,
        ["<Left>"] = false,
      },
      completion = {
        list = { selection = { preselect = false } },
        menu = {
          auto_show = function(ctx)
            return vim.fn.getcmdtype() == ":"
          end,
        },
        ghost_text = { enabled = true },
      },
    },

    keymap = {
      preset = "enter",
      ["<C-y>"] = { "select_and_accept" },
    },
  },
  ---@param opts blink.cmp.Config | { sources: { compat: string[] } }
  config = function(_, opts)
    if opts.snippets and opts.snippets.preset == "default" then
      opts.snippets.expand = LazyVim.cmp.expand
    end
    -- setup compat sources
    local enabled = opts.sources.default
    for _, source in ipairs(opts.sources.compat or {}) do
      opts.sources.providers[source] = vim.tbl_deep_extend(
        "force",
        { name = source, module = "blink.compat.source" },
        opts.sources.providers[source] or {}
      )
      if type(enabled) == "table" and not vim.tbl_contains(enabled, source) then
        table.insert(enabled, source)
      end
    end

    -- add ai_accept to <Tab> key

```

--------------------------------

### Enable Dart Parsing (nvim-treesitter)

Source: <https://www.lazyvim.org/extras/lang/dart>

Configures nvim-treesitter to ensure the Dart language parser is installed. This enables enhanced syntax highlighting and code navigation for Dart files.

```lua
opts = { ensure_installed = { "dart" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "dart" } },
}
```

--------------------------------

### Configure mini.surround with custom mappings

Source: <https://www.lazyvim.org/extras/editor/leap>

Configures the optional mini.surround plugin, remapping default 'gs' keys to 'gz' to prevent conflicts with Leap. It includes the full specification for installation and key binding definitions.

```lua
opts = {
  mappings = {
    add = "gza",
    delete = "gzd",
    find = "gzf",
    find_left = "gzF",
    highlight = "gzh",
    replace = "gzr",
    update_n_lines = "gzn",
  },
}

{
  "nvim-mini/mini.surround",
  optional = true,
  opts = {
    mappings = {
      add = "gza",
      delete = "gzd",
      find = "gzf",
      find_left = "gzF",
      highlight = "gzh",
      replace = "gzr",
      update_n_lines = "gzn",
    },
  },
  keys = {
    { "gz", "", desc = "+surround" },
  },
}
```

--------------------------------

### Configure Go Debugging Environment with nvim-dap

Source: <https://www.lazyvim.org/extras/lang/go>

Sets up the nvim-dap plugin for debugging, including specific configurations for Go development by depending on nvim-dap-go and mason.nvim for the 'delve' debugger.

```lua
opts = nil
```

```lua
{ "mfussenegger/nvim-dap", optional = true, dependencies = { { "mason-org/mason.nvim", opts = { ensure_installed = { "delve" } } }, { "leoluz/nvim-dap-go", opts = {} } } }
```

--------------------------------

### Configure Elm syntax highlighting with nvim-treesitter

Source: <https://www.lazyvim.org/extras/lang/elm>

Configures nvim-treesitter to ensure the Elm parser is installed. This enables syntax highlighting and advanced code navigation for Elm files.

```lua
opts = { ensure_installed = { "elm" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "elm" } },
}
```

--------------------------------

### Configure project.nvim in LazyVim

Source: <https://www.lazyvim.org/extras/util/project>

Sets up the project.nvim plugin with manual mode enabled. It also customizes the history utility to allow deletion of projects and loads the telescope.nvim projects extension.

```lua
opts = {
  manual_mode = true,
}

```

```lua
{
  "ahmedkhalf/project.nvim",
  opts = {
    manual_mode = true,
  },
  event = "VeryLazy",
  config = function(_, opts)
    require("project_nvim").setup(opts)
    local history = require("project_nvim.utils.history")
    history.delete_project = function(project)
      for k, v in pairs(history.recent_projects) do
        if v == project.value then
          history.recent_projects[k] = nil
          return
        end
      end
    end
    LazyVim.on_load("telescope.nvim", function()
      require("telescope").load_extension("projects")
    end)
  end,
}

```

--------------------------------

### Override Lualine.nvim Configuration with New Options

Source: <https://www.lazyvim.org/configuration/examples>

This example shows how to completely override the default configuration of `lualine.nvim` by returning a new options table from the `opts` function. This provides full control over the status line's appearance and content.

```lua
-- or you can return new options to override all the defaults
{
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function()
    return {

```

--------------------------------

### Configure Black with conform.nvim

Source: <https://www.lazyvim.org/extras/formatting/black>

Sets up Black as the preferred formatter for Python files using the conform.nvim plugin.

```lua
opts = {
  formatters_by_ft = {
    ["python"] = { "black" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      ["python"] = { "black" },
    },
  },
}
```

--------------------------------

### Configure Optional render-markdown.nvim Plugin in LazyVim

Source: <https://www.lazyvim.org/extras/ai/avante>

This snippet configures the optional render-markdown.nvim plugin to support rendering markdown and Avante file types. It emphasizes the need for proper setup when lazy loading is enabled.

```lua
opts = {
  file_types = { "markdown", "Avante" },
}
```

```lua
{
  "MeanderingProgrammer/render-markdown.nvim",
  optional = true,
  opts = {
    file_types = { "markdown", "Avante" },
  },
  ft = { "markdown", "Avante" },
}
```

--------------------------------

### Configure todo-comments.nvim Keybindings (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

This snippet defines keybindings for the todo-comments.nvim plugin, allowing users to quickly open todo comment pickers. It sets up mappings for '<leader>st' to show all todos and '<leader>sT' to show specific keywords like TODO, FIX, and FIXME. This requires the todo-comments.nvim plugin to be installed and optionally configured.

```lua
{
  "folke/todo-comments.nvim",
  optional = true,
  -- stylua: ignore 
  keys = {
    { "<leader>st", function() Snacks.picker.todo_comments() end, desc = "Todo" },
    { "<leader>sT", function () Snacks.picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME" } }) end, desc = "Todo/Fix/Fixme" },
  },
}
```

--------------------------------

### Configure Window Resizing and Plugin Integration in LazyVim (Lua)

Source: <https://www.lazyvim.org/extras/ui/edgy>

This Lua code configures window resizing keybindings and integrates plugins like neo-tree.nvim, trouble.nvim, and snacks_terminal into the LazyVim setup. It defines custom layouts and filters for these plugins.

```Lua
{
  right = {
    { title = "Grug Far", ft = "grug-far", size = { width = 0.4 } },
  },
  keys = {
    -- increase width
    ["<c-Right>"] = function(win)
      win:resize("width", 2)
    end,
    -- decrease width
    ["<c-Left>"] = function(win)
      win:resize("width", -2)
    end,
    -- increase height
    ["<c-Up>"] = function(win)
      win:resize("height", 2)
    end,
    -- decrease height
    ["<c-Down>"] = function(win)
      win:resize("height", -2)
    end,
  },
}

if LazyVim.has("neo-tree.nvim") then
  local pos = {
    filesystem = "left",
    buffers = "top",
    git_status = "right",
    document_symbols = "bottom",
    diagnostics = "bottom",
  }
  local sources = LazyVim.opts("neo-tree.nvim").sources or {}
  for i, v in ipairs(sources) do
    table.insert(opts.left, i, {
      title = "Neo-Tree " .. v:gsub("_", " "):gsub("^%l", string.upper),
      ft = "neo-tree",
      filter = function(buf)
        return vim.b[buf].neo_tree_source == v
      end,
      pinned = true,
      open = function()
        vim.cmd(("Neotree show position=%s %s dir=%s"):format(pos[v] or "bottom", v, LazyVim.root()))
      end,
    })
  end
end

-- trouble
for _, pos in ipairs({ "top", "bottom", "left", "right" }) do
  opts[pos] = opts[pos] or {}
  table.insert(opts[pos], {
    ft = "trouble",
    filter = function(_buf, win)
      return vim.w[win].trouble
        and vim.w[win].trouble.position == pos
        and vim.w[win].trouble.type == "split"
        and vim.w[win].trouble.relative == "editor"
        and not vim.w[win].trouble_preview
    end,
  })
end

-- snacks terminal
for _, pos in ipairs({ "top", "bottom", "left", "right" }) do
  opts[pos] = opts[pos] or {}
  table.insert(opts[pos], {
    ft = "snacks_terminal",
    size = { height = 0.4 },
    title = "%{b:snacks_terminal.id}: %{b:term_title}",
    filter = function(_buf, win)
      return vim.w[win].snacks_win
        and vim.w[win].snacks_win.position == pos
        and vim.w[win].snacks_win.relative == "editor"
        and not vim.w[win].trouble_preview
    end,
  })
end
return opts
```

--------------------------------

### Configure nvim-treesitter for Angular

Source: <https://www.lazyvim.org/extras/lang/angular>

Configures nvim-treesitter to ensure Angular and SCSS parsers are installed and automatically enables the Angular treesitter parser for specific component file patterns.

```lua
opts = function(_, opts)  
  if type(opts.ensure_installed) == "table" then  
    vim.list_extend(opts.ensure_installed, { "angular", "scss" })  
  end  
  vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {  
    pattern = { "*.component.html", "*.container.html" },  
    callback = function()  
      vim.treesitter.start(nil, "angular")  
    end,  
  })  
end
```

```lua
{  
  "nvim-treesitter",  
  opts = function(_, opts)  
    if type(opts.ensure_installed) == "table" then  
      vim.list_extend(opts.ensure_installed, { "angular", "scss" })  
    end  
    vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {  
      pattern = { "*.component.html", "*.container.html" },  
      callback = function()  
        vim.treesitter.start(nil, "angular")  
      end,  
    })  
  end,  
}
```

--------------------------------

### Configure neotest with vstest adapter

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Sets up the neotest framework with the neotest-vstest adapter. This configuration includes the necessary dependency declaration and the adapter options block.

```lua
opts = {
  adapters = {
    ["neotest-vstest"] = {
      -- Here we can set options for neotest-vstest
    },
  },
}
```

```lua
{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "Nsidorenco/neotest-vstest",
  },
  opts = {
    adapters = {
      ["neotest-vstest"] = {
        -- Here we can set options for neotest-vstest
      },
    },
  },
}
```

--------------------------------

### Configure Typst Formatting with Conform

Source: <https://www.lazyvim.org/extras/lang/typst>

Sets up typstyle as the preferred formatter for Typst files using conform.nvim.

```lua
opts = { formatters_by_ft = { typst = { "typstyle", lsp_format = "prefer" }, }, }
```

```lua
{ "stevearc/conform.nvim", optional = true, opts = { formatters_by_ft = { typst = { "typstyle", lsp_format = "prefer" }, }, }
```

--------------------------------

### Integrate Trouble.nvim with Snacks Picker

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

Extends the Snacks.nvim picker configuration to include a custom action for opening results in Trouble.nvim. It checks if the plugin is installed and binds the action to a specific key combination.

```lua
opts = function(_, opts)
  if LazyVim.has("trouble.nvim") then
    return vim.tbl_deep_extend("force", opts or {}, {
      picker = {
        actions = {
          trouble_open = function(...)
            return require("trouble.sources.snacks").actions.trouble_open.action(...)
          end,
        },
        win = {
          input = {
            keys = {
              ["<a-t>"] = {
                "trouble_open",
                mode = { "n", "i" },
              },
            },
          },
        },
      },
    })
  end
end
```

--------------------------------

### Configure none-ls.nvim for CMake Linting

Source: <https://www.lazyvim.org/extras/lang/cmake>

Integrates 'cmake_lint' from none-ls.nvim to provide diagnostic capabilities for CMake files. This setup enhances code quality by identifying potential issues in CMake scripts.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.diagnostics.cmake_lint,
  })
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.diagnostics.cmake_lint,
    })
  end,
}
```

--------------------------------

### LazyVim Custom Keymaps Setup

Source: <https://www.lazyvim.org/configuration/general>

This Lua file is intended for defining custom keymaps in LazyVim. Keymaps are automatically loaded on the VeryLazy event. It serves as a placeholder for user-defined shortcuts, complementing the default keymaps provided by LazyVim.

```lua
-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

```

--------------------------------

### Configure conform.nvim for Twig formatting

Source: <https://www.lazyvim.org/extras/lang/twig>

Sets up conform.nvim to use twig-cs-fixer for formatting Twig files.

```lua
opts = {
  formatters_by_ft = {
    twig = { "twig-cs-fixer" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      twig = { "twig-cs-fixer" },
    },
  },
}
```

--------------------------------

### Configure blink-cmp-avante Plugin in LazyVim

Source: <https://www.lazyvim.org/extras/ai/avante>

This snippet shows the basic configuration for the blink-cmp-avante plugin, which likely provides integration for Avante.nvim with a completion system. It's configured to be lazy-loaded.

```lua
opts = nil
```

```lua
{ "Kaiser-Yang/blink-cmp-avante" }
```

--------------------------------

### Configure Telescope with Fzf-Lua Extra

Source: <https://www.lazyvim.org/news>

This configuration shows how to enable the `editor.telescope` extra to use `telescope.nvim` instead of the default `fzf-lua`. It's a way to revert to a previously used plugin for fuzzy finding.

```lua
-- To use telescope.nvim instead of fzf-lua, enable the 'editor.telescope' extra
```

--------------------------------

### Configure nvim-treesitter for Go

Source: <https://www.lazyvim.org/extras/lang/go>

This snippet configures the nvim-treesitter plugin to ensure necessary Go-related parsers are installed. It specifies the 'go', 'gomod', 'gowork', and 'gosum' parsers for accurate syntax analysis and highlighting.

```lua
opts = { ensure_installed = { "go", "gomod", "gowork", "gosum" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "go", "gomod", "gowork", "gosum" } },
}
```

--------------------------------

### Configure nvim-treesitter for Terraform and HCL

Source: <https://www.lazyvim.org/extras/lang/terraform>

This snippet configures the nvim-treesitter plugin to ensure that the 'terraform' and 'hcl' parsers are installed. This is crucial for syntax highlighting and other tree-sitter based features for Terraform and HCL files.

```lua
opts = { ensure_installed = { "terraform", "hcl" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "terraform", "hcl" } },
}
```

--------------------------------

### Configure chezmoi.vim plugin

Source: <https://www.lazyvim.org/extras/util/chezmoi>

Sets up the alker0/chezmoi.vim plugin for highlighting Chezmoi template files. It configures the source directory path and enables temporary buffer usage.

```lua
opts = nil
```

```lua
{
  "alker0/chezmoi.vim",
  init = function()
    vim.g["chezmoi#use_tmp_buffer"] = 1
    vim.g["chezmoi#source_dir_path"] = vim.env.HOME .. "/.local/share/chezmoi"
  end,
}
```

--------------------------------

### Configure cmake-tools.nvim for CMake Projects

Source: <https://www.lazyvim.org/extras/lang/cmake>

Configures the cmake-tools.nvim plugin to automatically load when a CMakeLists.txt file is detected in the current directory or upon directory changes. This setup enhances CMake project management within Neovim.

```lua
opts = {}
```

```lua
{
  "Civitasv/cmake-tools.nvim",
  lazy = true,
  init = function()
    local loaded = false
    local function check()
      local cwd = vim.uv.cwd()
      if vim.fn.filereadable(cwd .. "/CMakeLists.txt") == 1 then
        require("lazy").load({ plugins = { "cmake-tools.nvim" } })
        loaded = true
      end
    end
    check()
    vim.api.nvim_create_autocmd("DirChanged", {
      callback = function()
        if not loaded then
          check()
        end
      end,
    })
  end,
  opts = {},
}
```

```lua
opts = nil
```

```lua
{ "cmake-tools.nvim" }
```

--------------------------------

### Define Mason and mason-lspconfig Plugin Specs

Source: <https://www.lazyvim.org/plugins/lsp>

Lazy loading specifications for mason.nvim and mason-lspconfig.nvim plugins.

```lua
{
  "mason.nvim",
  { "mason-org/mason-lspconfig.nvim", config = function() end },
}
```

--------------------------------

### Configure nvim-lspconfig for PHP Servers

Source: <https://www.lazyvim.org/extras/lang/php>

Sets up LSP servers for PHP, specifically enabling 'phpactor' or 'intelephense' based on the 'lsp' variable. This allows for features like autocompletion and diagnostics.

```lua
opts = {
  servers = {
    phpactor = {
      enabled = lsp == "phpactor",
    },
    intelephense = {
      enabled = lsp == "intelephense",
    },
    [lsp] = {
      enabled = true,
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      phpactor = {
        enabled = lsp == "phpactor",
      },
      intelephense = {
        enabled = lsp == "intelephense",
      },
      [lsp] = {
        enabled = true,
      },
    },
  },
}
```

--------------------------------

### Configure nvim-treesitter for SQL Syntax Highlighting (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

This optional configuration snippet for nvim-treesitter ensures that the 'sql' language parser is installed. nvim-treesitter provides robust syntax highlighting and code parsing capabilities for various programming languages, including SQL.

```lua
{
  "nvim-treesitter/nvim-treesitter",
  optional = true,
  opts = { ensure_installed = { "sql" } },
}
```

--------------------------------

### Setup nvim-lspconfig for TypeScript Servers

Source: <https://www.lazyvim.org/extras/lang/typescript>

Configures the `nvim-lspconfig` plugin to manage TypeScript language servers. It ensures that the specified LSP server (determined by `extra.name` or defaulting to 'vtsls') is enabled, while others like 'tsserver', 'ts_ls', and 'tsgo' are also recognized.

```lua
opts = function(_, opts)  
  local lsp = extra.name or "vtsls"  
  local servers = { "tsserver", "ts_ls", "vtsls", "tsgo", lsp }  
  for _, server in ipairs(servers) do  
    opts.servers[server] = opts.servers[server] or {}  
    opts.servers[server].enabled = server == lsp  
  end  
end  
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = function(_, opts)  
    local lsp = extra.name or "vtsls"  
    local servers = { "tsserver", "ts_ls", "vtsls", "tsgo", lsp }  
    for _, server in ipairs(servers) do  
      opts.servers[server] = opts.servers[server] or {}  
      opts.servers[server].enabled = server == lsp  
    end  
  end,
}
```

--------------------------------

### Bootstrap and Configure lazy.nvim

Source: <https://www.lazyvim.org/configuration/lazy.nvim>

This script checks for the existence of lazy.nvim in the Neovim data directory and clones it via git if missing. It then configures the plugin manager with default settings, plugin imports, and performance optimizations.

```lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"  
if not (vim.uv or vim.loop).fs_stat(lazypath) then  
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"  
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })  
  if vim.v.shell_error ~= 0 then  
    vim.api.nvim_echo({  
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },  
      { out, "WarningMsg" },  
      { "\nPress any key to exit..." },  
    }, true, {})  
    vim.fn.getchar()  
    os.exit(1)  
  end  
end  
vim.opt.rtp:prepend(lazypath)  
  
require("lazy").setup({  
  spec = {  
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },  
    { import = "plugins" },  
  },  
  defaults = {  
    lazy = false,  
    version = false,  
  },  
  install = { colorscheme = { "tokyonight", "habamax" } },  
  checker = {  
    enabled = true,  
    notify = false,  
  },  
  performance = {  
    rtp = {  
      disabled_plugins = {  
        "gzip",  
        "tarPlugin",  
        "tohtml",  
        "tutor",  
        "zipPlugin",  
      },  
    },  
  },  
})
```

--------------------------------

### Configure nvim-metals for Scala LSP

Source: <https://www.lazyvim.org/extras/lang/scala>

Sets up the Metals language server with custom settings for compilation, implicit argument display, and DAP integration.

```lua
opts = function()
  local metals_config = require("metals").bare_config()
  metals_config.init_options.statusBarProvider = "off"
  metals_config.settings = {
    verboseCompilation = true,
    showImplicitArguments = true,
    showImplicitConversionsAndClasses = true,
    showInferredType = true,
    superMethodLensesEnabled = true,
    excludedPackages = {
      "akka.actor.typed.javadsl",
      "org.apache.pekko.actor.typed.javadsl",
      "com.github.swagger.akka.javadsl",
    },
    testUserInterface = "Test Explorer",
  }
  metals_config.on_attach = function(client, bufnr)
    require("metals").setup_dap()
  end
  return metals_config
end
```

```lua
{
  "scalameta/nvim-metals",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>me", function() require("telescope").extensions.metals.commands() end, desc = "Metals commands" },
    { "<leader>mc", function() require("metals").compile_cascade() end, desc = "Metals compile cascade" },
    { "<leader>mh", function() require("metals").hover_worksheet() end, desc = "Metals hover worksheet" },
  },
  ft = { "scala", "sbt", "java" },
  opts = function() ... end,
  config = function(self, metals_config) ... end
}
```

--------------------------------

### lazydev.nvim Plugin Configuration

Source: <https://www.lazyvim.org/plugins/coding>

This code snippet shows how to configure the lazydev.nvim plugin within a Neovim setup. It includes the plugin's source, filetype trigger, command to activate it, and the specific options for configuring the LuaLS library paths.

```lua
{
  "folke/lazydev.nvim",
  ft = "lua",
  cmd = "LazyDev",
  opts = {
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      { path = "LazyVim", words = { "LazyVim" } },
      { path = "snacks.nvim", words = { "Snacks" } },
      { path = "lazy.nvim", words = { "LazyVim" } },
      { path = "nvim-lspconfig", words = { "lspconfig.settings" } },
    },
  },
}
```

--------------------------------

### Configure Telescope Picker in Lua

Source: <https://www.lazyvim.org/extras/editor/telescope>

This snippet shows how to configure the Telescope plugin to be used as the default picker in LazyVim. It is useful if you prefer not to use the default `:LazyExtras` command for setup. The configuration is done within the `lua/config/options.lua` file.

```lua
-- In case you don't want to use :LazyExtras, 
-- then you need to set the option below. 
vim.g.lazyvim_picker = "telescope"  

```

--------------------------------

### Configure telescope.nvim for Haskell Search (Optional)

Source: <https://www.lazyvim.org/extras/lang/haskell>

Sets up the telescope.nvim plugin with optional support for Haskell development, specifically integrating the telescope_hoogle extension. This allows for powerful fuzzy finding and searching capabilities.

```lua
opts = nil
```

```lua
{
  "nvim-telescope/telescope.nvim",
  optional = true,
  specs = {
    {
      "luc-tielen/telescope_hoogle",
      ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
      opts = function()
        LazyVim.on_load("telescope.nvim", function()
          require("telescope").load_extension("ht")
        end)
      end,
      keys = {
        {
          "<localleader>H",
          "<cmd>Telescope hoogle<cr>",
          ft = "haskell",
          desc = "Hoogle",
        },
      },
    },
  },
}
```

--------------------------------

### Update nvim-treesitter to Main Branch

Source: <https://www.lazyvim.org/news>

This snippet relates to migrating the `nvim-treesitter` plugin to its main branch. It notes that the `tree-sitter` CLI is now required for installing parsers and suggests running `:checkhealth nvim-treesitter` after updating.

```lua
-- Migrated to nvim-treesitter main branch
-- Requires 'tree-sitter' CLI for parser installation.
-- Run :checkhealth nvim-treesitter after updating.
```

--------------------------------

### Configure nvim-lspconfig with gopls for Go

Source: <https://www.lazyvim.org/extras/lang/go>

This snippet sets up the nvim-lspconfig plugin to use the 'gopls' language server for Go projects. It includes detailed configuration for gopls, enabling features like gofumpt, codelenses, semantic highlighting, and various analyses. It also includes a workaround for semantic token provider issues.

```lua
opts = {
  servers = {
    gopls = {
      settings = {
        gopls = {
          gofumpt = true,
          codelenses = {
            gc_details = false,
            generate = true,
            regenerate_cgo = true,
            run_govulncheck = true,
            test = true,
            tidy = true,
            upgrade_dependency = true,
            vendor = true,
          },
          hints = {
            assignVariableTypes = true,
            compositeLiteralFields = true,
            compositeLiteralTypes = true,
            constantValues = true,
            functionTypeParameters = true,
            parameterNames = true,
            rangeVariableTypes = true,
          },
          analyses = {
            nilness = true,
            unusedparams = true,
            unusedwrite = true,
            useany = true,
          },
          usePlaceholders = true,
          completeUnimported = true,
          staticcheck = true,
          directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
          semanticTokens = true,
        },
      },
    },
  },
  setup = {
    gopls = function(_, opts)
      -- workaround for gopls not supporting semanticTokensProvider
      -- https://github.com/golang/go/issues/54531#issuecomment-1464982242
      Snacks.util.lsp.on({ name = "gopls" }, function(_, client)
        if not client.server_capabilities.semanticTokensProvider then
          local semantic = client.config.capabilities.textDocument.semanticTokens
          client.server_capabilities.semanticTokensProvider = {
            full = true,
            legend = {
              tokenTypes = semantic.tokenTypes,
              tokenModifiers = semantic.tokenModifiers,
            },
            range = true,
          }
        end
      end)
      -- end workaround
    end,
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      gopls = {
        settings = {
          gopls = {
            gofumpt = true,
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            analyses = {
              nilness = true,
              unusedparams = true,
              unusedwrite = true,
              useany = true,
            },
            usePlaceholders = true,
            completeUnimported = true,
            staticcheck = true,
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
            semanticTokens = true,
          },
        },
      },
    },
    setup = {
      gopls = function(_, opts)
        -- workaround for gopls not supporting semanticTokensProvider
        -- https://github.com/golang/go/issues/54531#issuecomment-1464982242
        Snacks.util.lsp.on({ name = "gopls" }, function(_, client)
          if not client.server_capabilities.semanticTokensProvider then
            local semantic = client.config.capabilities.textDocument.semanticTokens
            client.server_capabilities.semanticTokensProvider = {
              full = true,
              legend = {
                tokenTypes = semantic.tokenTypes,
                tokenModifiers = semantic.tokenModifiers,
              },
              range = true,
            }
          end
        end)
        -- end workaround
      end,
    },
  },
}
```

--------------------------------

### Configure Nushell LSP with nvim-lspconfig

Source: <https://www.lazyvim.org/extras/lang/nushell>

This snippet configures the nvim-lspconfig plugin to enable language server support for Nushell. It specifies the Nushell server and its default options. Ensure nvim-lspconfig is installed and the Nushell language server is available in your environment.

```lua
opts = {
  servers = {
    nushell = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      nushell = {},
    },
  },
}
```

--------------------------------

### Configure conform.nvim for Dotnet formatting

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Configures conform.nvim to use csharpier for C# files and fantomas for F# files.

```lua
opts = {
  formatters_by_ft = {
    cs = { "csharpier" },
    fsharp = { "fantomas" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      cs = { "csharpier" },
      fsharp = { "fantomas" },
    },
  },
}
```

--------------------------------

### Configure nvim-dap for Java Remote Debugging

Source: <https://www.lazyvim.org/extras/lang/java>

Configures the nvim-dap plugin to attach to a remote Java process. It defines the debugger configuration and ensures necessary Mason packages like java-debug-adapter and java-test are installed.

```lua
opts = function() local dap = require("dap") dap.configurations.java = { { type = "java", request = "attach", name = "Debug (Attach) - Remote", hostName = "127.0.0.1", port = 5005 } } end
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  opts = function() 
    local dap = require("dap")
    dap.configurations.java = {
      { type = "java", request = "attach", name = "Debug (Attach) - Remote", hostName = "127.0.0.1", port = 5005 }
    }
  end,
  dependencies = {
    { "mason-org/mason.nvim", opts = { ensure_installed = { "java-debug-adapter", "java-test" } } }
  }
}
```

--------------------------------

### Configure baleia.nvim for Log Colorization

Source: <https://www.lazyvim.org/extras/lang/clojure>

This snippet configures baleia.nvim to colorize the output of log buffers, making it easier to read and parse log messages. It includes options for line starting points and custom commands.

```lua
opts = {
  line_starts_at = 3,
}
```

```lua
{
  "m00qek/baleia.nvim",
  opts = {
    line_starts_at = 3,
  },
  config = function(_, opts)
    vim.g.conjure_baleia = require("baleia").setup(opts)

    vim.api.nvim_create_user_command("BaleiaColorize", function()
      vim.g.conjure_baleia.once(vim.api.nvim_get_current_buf())
    end, { bang = true })

    vim.api.nvim_create_user_command("BaleiaLogs", vim.g.conjure_baleia.logger.show, { bang = true })
  end,
}
```

--------------------------------

### Configure nvim-ts-autotag for HTML/JSX

Source: <https://www.lazyvim.org/plugins/treesitter>

Enables automatic closing tag generation for HTML and JSX files using the nvim-ts-autotag plugin. The configuration is minimal, primarily involving the plugin's inclusion in the LazyVim setup.

```lua
opts = {}

{
  "windwp/nvim-ts-autotag",
  event = "LazyFile",
  opts = {},
}
```

--------------------------------

### Configure aerial.nvim with LazyVim

Source: <https://www.lazyvim.org/extras/editor/aerial>

Sets up the aerial.nvim plugin with custom options for icon kinds and filtering. It defines the attachment mode, backends, layout, and guides for the aerial interface. This configuration is essential for the core functionality of aerial.nvim.

```lua
opts = function()  
  local icons = vim.deepcopy(LazyVim.config.icons.kinds)  
  
  -- HACK: fix lua's weird choice for `Package` for control  
  -- structures like if/else/for/etc.  
  icons.lua = { Package = icons.Control }  
  
  ---@type table<string, string[]>|false  
  local filter_kind = false  
  if LazyVim.config.kind_filter then  
    filter_kind = assert(vim.deepcopy(LazyVim.config.kind_filter))  
    filter_kind._ = filter_kind.default  
    filter_kind.default = nil  
  end  
  
  local opts = {  
    attach_mode = "global",  
    backends = { "lsp", "treesitter", "markdown", "man" },  
    show_guides = true,  
    layout = {  
      resize_to_content = false,  
      win_opts = {  
        winhl = "Normal:NormalFloat,FloatBorder:NormalFloat,SignColumn:SignColumnSB",  
        signcolumn = "yes",  
        statuscolumn = " ",  
      },  
    },  
    icons = icons,  
    filter_kind = filter_kind,  
    -- stylua: ignore  
    guides = {  
      mid_item   = "├╴",  
      last_item  = "└╴",  
      nested_top = "│ ",  
      whitespace = "  ",  
    },  
  }  
  return opts  
end  
```

```lua
{  
  "stevearc/aerial.nvim",  
  event = "LazyFile",  
  opts = function()  
    local icons = vim.deepcopy(LazyVim.config.icons.kinds)  
  
    -- HACK: fix lua's weird choice for `Package` for control  
    -- structures like if/else/for/etc.  
    icons.lua = { Package = icons.Control }  
  
    ---@type table<string, string[]>|false  
    local filter_kind = false  
    if LazyVim.config.kind_filter then  
      filter_kind = assert(vim.deepcopy(LazyVim.config.kind_filter))  
      filter_kind._ = filter_kind.default  
      filter_kind.default = nil  
    end  
  
    local opts = {  
      attach_mode = "global",  
      backends = { "lsp", "treesitter", "markdown", "man" },  
      show_guides = true,  
      layout = {  
        resize_to_content = false,  
        win_opts = {  
          winhl = "Normal:NormalFloat,FloatBorder:NormalFloat,SignColumn:SignColumnSB",  
          signcolumn = "yes",  
          statuscolumn = " ",  
        },  
      },  
      icons = icons,  
      filter_kind = filter_kind,  
      -- stylua: ignore  
      guides = {  
        mid_item   = "├╴",  
        last_item  = "└╴",  
        nested_top = "│ ",  
        whitespace = "  ",  
      },  
    }  
    return opts  
  end,  
  keys = {  
    { "<leader>cs", "<cmd>AerialToggle<cr>", desc = "Aerial (Symbols)" },  
  },  
}  
```

--------------------------------

### Setup mini.indentscope Plugin in LazyVim

Source: <https://www.lazyvim.org/extras/ui/mini-indentscope>

Configures the mini.indentscope plugin within the LazyVim plugin manager. It sets up autocommands to disable the indent scope for specific file types and user events to prevent conflicts.

```lua
{
  "nvim-mini/mini.indentscope",
  version = false, -- wait till new 0.7.0 release to put it back on semver
  event = "LazyFile",
  opts = {
    -- symbol = "▏",
    symbol = "│",
    options = { try_as_border = true },
  },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "Trouble",
        "alpha",
        "dashboard",
        "fzf",
        "help",
        "lazy",
        "mason",
        "neo-tree",
        "notify",
        "sidekick_terminal",
        "snacks_dashboard",
        "snacks_notif",
        "snacks_terminal",
        "snacks_win",
        "toggleterm",
        "trouble",
      },
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })

    vim.api.nvim_create_autocmd("User", {
      pattern = "SnacksDashboardOpened",
      callback = function(data)
        vim.b[data.buf].miniindentscope_disable = true
      end,
    })
  end,
}
```

--------------------------------

### Enable JSON Language Support in LazyVim

Source: <https://www.lazyvim.org/configuration/examples>

This configuration adds support for JSON, JSON5, and JSONC languages by installing the jsonls and schemastore packages and setting up treesitter. It's a common pattern for enhancing code editing capabilities.

```lua
-- add jsonls and schemastore packages, and setup treesitter for json, json5 and jsonc
{ import = "lazyvim.plugins.extras.lang.json" }
```

--------------------------------

### Configure nvim-lspconfig Keybindings in LazyVim

Source: <https://www.lazyvim.org/extras/editor/fzf>

This snippet shows how to configure keybindings for nvim-lspconfig within LazyVim. It maps common LSP actions like goto definition and references to specific key combinations using FzfLua for enhanced navigation. This configuration is typically placed within your LazyVim setup.

```lua
opts = {
  servers = {
    -- stylua: ignore
    ["*" ] = {
      keys = {
        { "gd", "<cmd>FzfLua lsp_definitions     jump1=true ignore_current_line=true<cr>", desc = "Goto Definition", has = "definition" },
        { "gr", "<cmd>FzfLua lsp_references      jump1=true ignore_current_line=true<cr>", desc = "References", nowait = true },
        { "gI", "<cmd>FzfLua lsp_implementations jump1=true ignore_current_line=true<cr>", desc = "Goto Implementation" },
        { "gy", "<cmd>FzfLua lsp_typedefs        jump1=true ignore_current_line=true<cr>", desc = "Goto T[y]pe Definition" },
      }
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      -- stylua: ignore
      ["*" ] = {
        keys = {
          { "gd", "<cmd>FzfLua lsp_definitions     jump1=true ignore_current_line=true<cr>", desc = "Goto Definition", has = "definition" },
          { "gr", "<cmd>FzfLua lsp_references      jump1=true ignore_current_line=true<cr>", desc = "References", nowait = true },
          { "gI", "<cmd>FzfLua lsp_implementations jump1=true ignore_current_line=true<cr>", desc = "Goto Implementation" },
          { "gy", "<cmd>FzfLua lsp_typedefs        jump1=true ignore_current_line=true<cr>", desc = "Goto T[y]pe Definition" },
        }
      },
    },
  },
}
```

--------------------------------

### Setup nvim-treesitter Plugin with LazyVim (Lua)

Source: <https://www.lazyvim.org/plugins/treesitter>

This code snippet defines the nvim-treesitter plugin for LazyVim. It includes custom build logic to ensure the latest treesitter utilities are used and handles updating parsers. The configuration also sets up autocommands to enable features like syntax highlighting, indentation, and folds based on filetype.

```lua
{
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  version = false, -- last release is way too old and doesn't work on Windows
  build = function()
    local TS = require("nvim-treesitter")
    if not TS.get_installed then
      LazyVim.error("Please restart Neovim and run `:TSUpdate` to use the `nvim-treesitter` **main** branch.")
      return
    end
    -- make sure we're using the latest treesitter util
    package.loaded["lazyvim.util.treesitter"] = nil
    LazyVim.treesitter.build(function()
      TS.update(nil, { summary = true })
    end)
  end,
  event = { "LazyFile", "VeryLazy" },
  cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
  opts_extend = { "ensure_installed" },
  ---@alias lazyvim.TSFeat { enable?: boolean, disable?: string[] }
  ---@class lazyvim.TSConfig: TSConfig
  opts = {
    -- LazyVim config for treesitter
    indent = { enable = true }, ---@type lazyvim.TSFeat
    highlight = { enable = true }, ---@type lazyvim.TSFeat
    folds = { enable = true }, ---@type lazyvim.TSFeat
    ensure_installed = {
      "bash",
      "c",
      "diff",
      "html",
      "javascript",
      "jsdoc",
      "json",
      "lua",
      "luadoc",
      "luap",
      "markdown",
      "markdown_inline",
      "printf",
      "python",
      "query",
      "regex",
      "toml",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "xml",
      "yaml",
    },
  },
  ---@param opts lazyvim.TSConfig
  config = function(_, opts)
    local TS = require("nvim-treesitter")

    setmetatable(require("nvim-treesitter.install"), {
      __newindex = function(_, k) 
        if k == "compilers" then
          vim.schedule(function() 
            LazyVim.error({
              "Setting custom compilers for `nvim-treesitter` is no longer supported.",
              "",
              "For more info, see:",
              "- [compilers](https://docs.rs/cc/latest/cc/#compile-time-requirements)",
            })
          end)
        end
      end,
    })

    -- some quick sanity checks
    if not TS.get_installed then
      return LazyVim.error("Please use `:Lazy` and update `nvim-treesitter`")
    elseif type(opts.ensure_installed) ~= "table" then
      return LazyVim.error("`nvim-treesitter` opts.ensure_installed must be a table")
    end

    -- setup treesitter
    TS.setup(opts)
    LazyVim.treesitter.get_installed(true) -- initialize the installed langs

    -- install missing parsers
    local install = vim.tbl_filter(function(lang) 
      return not LazyVim.treesitter.have(lang)
    end, opts.ensure_installed or {})
    if #install > 0 then
      LazyVim.treesitter.build(function() 
        TS.install(install, { summary = true }):await(function() 
          LazyVim.treesitter.get_installed(true) -- refresh the installed langs
        end)
      end)
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("lazyvim_treesitter", { clear = true }),
      callback = function(ev) 
        local ft, lang = ev.match, vim.treesitter.language.get_lang(ev.match)
        if not LazyVim.treesitter.have(ft) then
          return
        end

        ---@param feat string
        ---@param query string
        local function enabled(feat, query)
          local f = opts[feat] or {} ---@type lazyvim.TSFeat
          return f.enable ~= false 
            and not (type(f.disable) == "table" and vim.tbl_contains(f.disable, lang))
            and LazyVim.treesitter.have(ft, query)
        end

        -- highlighting
        if enabled("highlight", "highlights") then
          pcall(vim.treesitter.start, ev.buf)
        end

        -- indents
        if enabled("indent", "indents") then
          LazyVim.set_default("indentexpr", "v:lua.LazyVim.treesitter.indentexpr()")
        end

        -- folds
        if enabled("folds", "folds") then
          if LazyVim.set_default("foldmethod", "expr") then

```

--------------------------------

### Integrate Codeium with nvim-cmp

Source: <https://www.lazyvim.org/extras/ai/codeium>

Configures the `nvim-cmp` plugin to include Codeium as a completion source. It inserts the 'codeium' source at the beginning of the sources list with a high priority, ensuring Codeium suggestions appear prominently. This requires `codeium.nvim` to be installed as a dependency.

```lua
opts = function(_, opts)
  table.insert(opts.sources, 1, {
    name = "codeium",
    group_index = 1,
    priority = 100,
  })
end
```

```lua
{
  "hrsh7th/nvim-cmp",
  optional = true,
  dependencies = { "codeium.nvim" },
  opts = function(_, opts)
    table.insert(opts.sources, 1, {
      name = "codeium",
      group_index = 1,
      priority = 100,
    })
  end,
}
```

--------------------------------

### Integrate Projects Button with alpha-nvim (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

This configuration adds a 'Projects' button to the alpha-nvim dashboard. It utilizes the dashboard's button creation function to define the button's appearance and action, which calls a Lua function from Snacks.picker.projects(). The button is then inserted into the dashboard's button list. This requires both alpha-nvim and snacks.nvim to be installed.

```lua
opts = function(_, dashboard) 
  local button = dashboard.button("p", " " .. " Projects", [[<cmd> lua Snacks.picker.projects() <cr>]]) 
  button.opts.hl = "AlphaButtons"
  button.opts.hl_shortcut = "AlphaShortcut"
  table.insert(dashboard.section.buttons.val, 4, button)
end
```

```lua
{
  "goolord/alpha-nvim",
  optional = true,
  opts = function(_, dashboard) 
    local button = dashboard.button("p", " " .. " Projects", [[<cmd> lua Snacks.picker.projects() <cr>]]) 
    button.opts.hl = "AlphaButtons"
    button.opts.hl_shortcut = "AlphaShortcut"
    table.insert(dashboard.section.buttons.val, 4, button)
  end,
}
```

--------------------------------

### Configure nvim-treesitter Options (Lua)

Source: <https://www.lazyvim.org/plugins/treesitter>

This snippet shows the configuration options for nvim-treesitter in LazyVim. It enables features like indentation, highlighting, and folds, and specifies a list of languages to ensure are installed. This configuration is typically placed in a LazyVim plugin configuration file.

```lua
opts = {
  -- LazyVim config for treesitter
  indent = { enable = true }, ---@type lazyvim.TSFeat
  highlight = { enable = true }, ---@type lazyvim.TSFeat
  folds = { enable = true }, ---@type lazyvim.TSFeat
  ensure_installed = {
    "bash",
    "c",
    "diff",
    "html",
    "javascript",
    "jsdoc",
    "json",
    "lua",
    "luadoc",
    "luap",
    "markdown",
    "markdown_inline",
    "printf",
    "python",
    "query",
    "regex",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "xml",
    "yaml",
  },
}
```

--------------------------------

### Configure Eslint for formatting

Source: <https://www.lazyvim.org/configuration/recipes>

Sets up Eslint to handle formatting via the LSP, ensuring that tsserver does not conflict with formatting tasks.

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = { eslint = {} },
    setup = {
      eslint = function()
        require("lazyvim.util").lsp.on_attach(function(client)
          if client.name == "eslint" then
            client.server_capabilities.documentFormattingProvider = true
          elseif client.name == "tsserver" then
            client.server_capabilities.documentFormattingProvider = false
          end
        end)
      end,
    },
  },
}
```

--------------------------------

### Configure rustaceanvim for Rust Development in Neovim

Source: <https://www.lazyvim.org/extras/lang/rust>

This snippet configures the rustaceanvim plugin for Neovim, setting up keymaps for code actions and debuggables. It also defines default settings for the rust-analyzer language server, including cargo configurations, diagnostics, and file exclusions. The configuration is intended for use with LazyVim and requires rust-analyzer to be installed.

```lua
opts = {
  server = {
    on_attach = function(_, bufnr)
      vim.keymap.set("n", "<leader>cR", function() 
        vim.cmd.RustLsp("codeAction")
      end, { desc = "Code Action", buffer = bufnr })
      vim.keymap.set("n", "<leader>dr", function() 
        vim.cmd.RustLsp("debuggables")
      end, { desc = "Rust Debuggables", buffer = bufnr })
    end,
    default_settings = {
      -- rust-analyzer language server configuration
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = true,
          loadOutDirsFromCheck = true,
          buildScripts = {
            enable = true,
          },
        },
        -- Add clippy lints for Rust if using rust-analyzer
        checkOnSave = diagnostics == "rust-analyzer",
        -- Enable diagnostics if using rust-analyzer
        diagnostics = {
          enable = diagnostics == "rust-analyzer",
        },
        procMacro = {
          enable = true,
        },
        files = {
          exclude = {
            ".direnv",
            ".git",
            ".jj",
            ".github",
            ".gitlab",
            "bin",
            "node_modules",
            "target",
            "venv",
            ".venv",
          },
          -- Avoid Roots Scanned hanging, see https://github.com/rust-lang/rust-analyzer/issues/12613#issuecomment-2096386344
          watcher = "client",
        },
      },
    },
  },
}
```

```lua
{
  "mrcjkb/rustaceanvim",
  ft = { "rust" },
  opts = {
    server = {
      on_attach = function(_, bufnr)
        vim.keymap.set("n", "<leader>cR", function() 
          vim.cmd.RustLsp("codeAction")
        end, { desc = "Code Action", buffer = bufnr })
        vim.keymap.set("n", "<leader>dr", function() 
          vim.cmd.RustLsp("debuggables")
        end, { desc = "Rust Debuggables", buffer = bufnr })
      end,
      default_settings = {
        -- rust-analyzer language server configuration
        ["rust-analyzer"] = {
          cargo = {
            allFeatures = true,
            loadOutDirsFromCheck = true,
            buildScripts = {
              enable = true,
            },
          },
          -- Add clippy lints for Rust if using rust-analyzer
          checkOnSave = diagnostics == "rust-analyzer",
          -- Enable diagnostics if using rust-analyzer
          diagnostics = {
            enable = diagnostics == "rust-analyzer",
          },
          procMacro = {
            enable = true,
          },
          files = {
            exclude = {
              ".direnv",
              ".git",
              ".jj",
              ".github",
              ".gitlab",
              "bin",
              "node_modules",
              "target",
              "venv",
              ".venv",
            },
            -- Avoid Roots Scanned hanging, see https://github.com/rust-lang/rust-analyzer/issues/12613#issuecomment-2096386344
            watcher = "client",
          },
        },
      },
    },
  },
  config = function(_, opts)
    if LazyVim.has("mason.nvim") then
      local codelldb = vim.fn.exepath("codelldb")
      local codelldb_lib_ext = io.popen("uname"):read("*l") == "Linux" and ".so" or ".dylib"
      local library_path = vim.fn.expand("$MASON/opt/lldb/lib/liblldb" .. codelldb_lib_ext)
      opts.dap = {
        adapter = require("rustaceanvim.config").get_codelldb_adapter(codelldb, library_path),
      }
    end
    vim.g.rustaceanvim = vim.tbl_deep_extend("keep", vim.g.rustaceanvim or {}, opts or {})
    if vim.fn.executable("rust-analyzer") == 0 then
      LazyVim.error(
        "**rust-analyzer** not found in PATH, please install it.\nhttps://rust-analyzer.github.io/",
        { title = "rustaceanvim" }
      )
    end
  end,
}
```

--------------------------------

### Configure lean.nvim plugin

Source: <https://www.lazyvim.org/extras/lang/lean>

Provides the default options and plugin specification for lean.nvim. These settings are for reference and do not need to be manually copied into the user configuration.

```lua
opts = nil
```

```lua
"Julian/lean.nvim"
```

--------------------------------

### Configure snacks.nvim Dashboard Integration (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

This snippet shows how to configure snacks.nvim to add a 'Projects' option to the dashboard. It modifies the dashboard's preset keys by inserting a new entry with an icon, keybinding, description, and action. This requires the snacks.nvim plugin to be installed.

```lua
opts = function(_, opts) 
  table.insert(opts.dashboard.preset.keys, 3, { 
    icon = " ", 
    key = "p", 
    desc = "Projects", 
    action = ":lua Snacks.picker.projects()", 
  }) 
end
```

```lua
{
  "folke/snacks.nvim",
  opts = function(_, opts) 
    table.insert(opts.dashboard.preset.keys, 3, { 
      icon = " ", 
      key = "p", 
      desc = "Projects", 
      action = ":lua Snacks.picker.projects()", 
    })
  end,
}
```

--------------------------------

### Configure nvim-lspconfig for Markdown

Source: <https://www.lazyvim.org/extras/lang/markdown>

Sets up the marksman language server for Markdown files within nvim-lspconfig.

```lua
opts = {
  servers = {
    marksman = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      marksman = {},
    },
  },
}
```

--------------------------------

### Refresh mini.starter on buffer event

Source: <https://www.lazyvim.org/extras/ui/mini-starter>

This Lua snippet checks if the current buffer's filetype is 'ministarter' and triggers a refresh using pcall. It is designed to be used within a Neovim autocmd configuration to ensure the dashboard remains updated.

```lua
if vim.bo[ev.buf].filetype == "ministarter" then
  pcall(starter.refresh)
end
```

--------------------------------

### Configure blink.cmp with Tabnine Provider

Source: <https://www.lazyvim.org/extras/ai/tabnine>

Sets up the blink.cmp plugin to use 'cmp_tabnine' as a completion provider. This configuration allows blink.cmp to integrate Tabnine's suggestions, specifying custom options like kind, score offset, and asynchronous behavior.

```lua
opts = {
  sources = {
    compat = { "cmp_tabnine" },
    providers = {
      cmp_tabnine = {
        kind = "TabNine",
        score_offset = 100,
        async = true,
      },
    },
  },
}
```

```lua
{
  "saghen/blink.cmp",
  optional = true,
  dependencies = { "tzachar/cmp-tabnine", "saghen/blink.compat" },
  opts = {
    sources = {
      compat = { "cmp_tabnine" },
      providers = {
        cmp_tabnine = {
          kind = "TabNine",
          score_offset = 100,
          async = true,
        },
      },
    },
  },
}
```

--------------------------------

### Configure neotest with rustaceanvim.neotest adapter

Source: <https://www.lazyvim.org/extras/lang/rust>

This configuration sets up the neotest plugin with the 'rustaceanvim.neotest' adapter. It's designed for running tests within a Rust development environment managed by neovim. The configuration is optional.

```lua
opts = {
  adapters = {
    ["rustaceanvim.neotest"] = {},
  },
}
```

```lua
{
  "nvim-neotest/neotest",
  optional = true,
  opts = {
    adapters = {
      ["rustaceanvim.neotest"] = {},
    },
  },
}
```

--------------------------------

### Enable Rego Parsing with nvim-treesitter

Source: <https://www.lazyvim.org/extras/lang/rego>

This configuration ensures that the 'rego' parser is installed and enabled for nvim-treesitter. This provides enhanced syntax highlighting, code folding, and other parsing-related features for Rego files within Neovim. Ensure 'rego' is listed in 'ensure_installed'.

```lua
opts = {
  ensure_installed = { "rego" },
}
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = { "rego" },
  },
}
```

--------------------------------

### Configure Go Debugging with nvim-dap-go

Source: <https://www.lazyvim.org/extras/lang/go>

Sets up the nvim-dap-go plugin for debugging Go applications within Neovim. It requires no specific options to be enabled by default.

```lua
opts = {}
```

```lua
{ "leoluz/nvim-dap-go", opts = {} }
```

--------------------------------

### Customize Telescope.nvim Options and Keymaps

Source: <https://www.lazyvim.org/configuration/examples>

Shows how to modify `telescope.nvim`'s default options and add custom keymaps. This includes changing the layout strategy and adding a keymap to find plugin files.

```lua
-- change some telescope options and a keymap to browse plugin files
{
  "nvim-telescope/telescope.nvim",
  keys = {
    -- add a keymap to browse plugin files
    -- stylua: ignore
    { 
      "<leader>fp",
      function() require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root }) end,
      desc = "Find Plugin File",
    },
  },
  -- change some options
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { prompt_position = "top" },
      sorting_strategy = "ascending",
      winblend = 0,
    },
  },
}
```

--------------------------------

### Configure LSP settings with deep merge

Source: <https://www.lazyvim.org/extras/lang/typescript/vtsls>

Demonstrates how to dynamically extend and merge language server settings using vim.tbl_deep_extend. This is useful for sharing configurations between related languages like TypeScript and JavaScript.

```lua
opts.settings.javascript = vim.tbl_deep_extend("force", {}, opts.settings.typescript, opts.settings.javascript or {})
```

--------------------------------

### Configure conform.nvim for SQL Formatting

Source: <https://www.lazyvim.org/extras/lang/sql>

This configuration sets up conform.nvim to use 'sqlfluff' for formatting SQL files. It defines the arguments for the 'sqlfluff' formatter and then registers 'sqlfluff' as a formatter for all SQL file types specified in `sql_ft`. This requires the conform.nvim plugin.

```lua
opts = function(_, opts) 
  opts.formatters.sqlfluff = {
    args = { "format", "--dialect=ansi", "-" },
  }
  for _, ft in ipairs(sql_ft) do 
    opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {} 
    table.insert(opts.formatters_by_ft[ft], "sqlfluff") 
  end 
end
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = function(_, opts) 
    opts.formatters.sqlfluff = {
      args = { "format", "--dialect=ansi", "-" },
    }
    for _, ft in ipairs(sql_ft) do 
      opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {} 
      table.insert(opts.formatters_by_ft[ft], "sqlfluff") 
    end 
  end,
}
```

--------------------------------

### Configure SQL Database Connections (Lua)

Source: <https://www.lazyvim.org/extras/lang/sql>

This snippet shows how to configure database connections for SQL development in LazyVim. It supports configuration via a Lua file (lua/config/options.lua or .lazy.lua) using either a dictionary or a list of dictionaries for connection details. Ensure sensitive information is kept out of version control by adding `.lazy.lua` to `.gitignore`.

```lua
-- Example configuration using dictionary with keys:
-- vim.g.dbs = {
--   dev = "Replace with your database connection URL.",
--   staging = "Replace with your database connection URL.",
-- }
-- or
-- Example configuration using a list of dictionaries:
-- vim.g.dbs = {
--   { name = "dev", url = "Replace with your database connection URL." },
--   { name = "staging", url = "Replace with your database connection URL." },
-- }

-- Create a `.lazy.lua` file in your project and set your connections like this:
-- ```lua
--    vim.g.dbs = {...}
--
--    return {}
-- ```
```

--------------------------------

### Configure alpha-nvim Dashboard - Lua

Source: <https://www.lazyvim.org/extras/ui/alpha>

This Lua code configures the alpha-nvim dashboard, setting up a custom logo, defining various buttons for common actions like finding files, creating new files, and managing sessions. It also customizes the highlighting for different sections of the dashboard and adjusts the layout. This configuration is intended to be used within a Neovim setup.

```lua
opts = function()  
  local dashboard = require("alpha.themes.dashboard")  
  local logo = [[  
       ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z  
       ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z      
       ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z         
       ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z           
       ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║  
       ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝  
  ]]  
  
  dashboard.section.header.val = vim.split(logo, "\n")  
  -- stylua: ignore  
  dashboard.section.buttons.val = {  
    dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),  
    dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),  
    dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),  
    dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),  
    dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),  
    dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),  
    dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),  
    dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),  
    dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),  
  }  
  for _, button in ipairs(dashboard.section.buttons.val) do  
    button.opts.hl = "AlphaButtons"  
    button.opts.hl_shortcut = "AlphaShortcut"  
  end  
  dashboard.section.header.opts.hl = "AlphaHeader"  
  dashboard.section.buttons.opts.hl = "AlphaButtons"  
  dashboard.section.footer.opts.hl = "AlphaFooter"  
  dashboard.opts.layout[1].val = 8  
  return dashboard  
end  
```

```lua
{
  "goolord/alpha-nvim",
  event = "VimEnter",
  enabled = true,
  init = false,
  opts = function()  
    local dashboard = require("alpha.themes.dashboard")  
    local logo = [[  
         ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z  
         ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z      
         ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z         
         ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z           
         ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║  
         ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝  
    ]]  
  
    dashboard.section.header.val = vim.split(logo, "\n")  
    -- stylua: ignore  
    dashboard.section.buttons.val = {  
      dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),  
      dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),  
      dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),  
      dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),  
      dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),  
      dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),  
      dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),  
      dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),  
      dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),  
    }  
    for _, button in ipairs(dashboard.section.buttons.val) do  
      button.opts.hl = "AlphaButtons"  
      button.opts.hl_shortcut = "AlphaShortcut"  
    end  
    dashboard.section.header.opts.hl = "AlphaHeader"  
    dashboard.section.buttons.opts.hl = "AlphaButtons"  
    dashboard.section.footer.opts.hl = "AlphaFooter"  
    dashboard.opts.layout[1].val = 8  
    return dashboard  
  end,
  config = function(_, dashboard)  
    -- close Lazy and re-open when the dashboard is ready  
    if vim.o.filetype == "lazy" then  
      vim.cmd.close()  
      vim.api.nvim_create_autocmd("User", {  
        once = true,  
        pattern = "AlphaReady",  
        callback = function()  
          require("lazy").show()  
        end,  
      })  
    end  
  
    require("alpha").setup(dashboard.opts)  
  
    vim.api.nvim_create_autocmd("User", {  
      once = true,  
      pattern = "LazyVimStarted",  
      callback = function()  
        local stats = require("lazy").stats()  
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)  
        dashboard.section.footer.val = "⚡ Neovim loaded "  
          .. stats.loaded  
          .. "/"  
          .. stats.count  
          .. " plugins in "  
          .. ms  
          .. "ms"  
        pcall(vim.cmd.AlphaRedraw)  
      end,  
    })
  end
}
```

--------------------------------

### Configure Fzf as LazyVim Picker

Source: <https://www.lazyvim.org/extras/editor/fzf>

This snippet shows how to set Fzf as the default picker in LazyVim by configuring the `lazyvim_picker` global variable. This is useful if you prefer not to use the `:LazyExtras` command for setup. It directly influences which fuzzy finder plugin LazyVim utilizes.

```lua
vim.g.lazyvim_picker = "fzf"
```

--------------------------------

### Configure none-ls.nvim for Dotnet formatting

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Registers csharpier and fantomas as formatting sources within the none-ls.nvim plugin.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = opts.sources or {}
  table.insert(opts.sources, nls.builtins.formatting.csharpier)
  table.insert(opts.sources, nls.builtins.formatting.fantomas)
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = opts.sources or {}
    table.insert(opts.sources, nls.builtins.formatting.csharpier)
    table.insert(opts.sources, nls.builtins.formatting.fantomas)
  end,
}
```

--------------------------------

### Configure which-key.nvim Presets and Spec in Lua

Source: <https://www.lazyvim.org/plugins/editor>

This Lua code configures the which-key.nvim plugin with a 'helix' preset and defines a 'spec' for custom keybindings. It groups keybindings by category (e.g., 'tabs', 'code', 'git') and allows for custom descriptions and dynamic expansions for buffer and window related commands. This setup enhances the user experience by making keybindings more discoverable.

```lua
opts = {
  preset = "helix",
  defaults = {},
  spec = {
    {
      mode = { "n", "x" },
      { "<leader><tab>", group = "tabs" },
      { "<leader>c", group = "code" },
      { "<leader>d", group = "debug" },
      { "<leader>dp", group = "profiler" },
      { "<leader>f", group = "file/find" },
      { "<leader>g", group = "git" },
      { "<leader>gh", group = "hunks" },
      { "<leader>q", group = "quit/session" },
      { "<leader>s", group = "search" },
      { "<leader>u", group = "ui" },
      { "<leader>x", group = "diagnostics/quickfix" },
      { "[", group = "prev" },
      { "]", group = "next" },
      { "g", group = "goto" },
      { "gs", group = "surround" },
      { "z", group = "fold" },
      {
        "<leader>b",
        group = "buffer",
        expand = function()
          return require("which-key.extras").expand.buf()
        end,
      },
      {
        "<leader>w",
        group = "windows",
        proxy = "<c-w>",
        expand = function()
          return require("which-key.extras").expand.win()
        end,
      },
      -- better descriptions
      { "gx", desc = "Open with system app" },
    },
  },
}
```

--------------------------------

### Configure Codeium with Blink.compat

Source: <https://www.lazyvim.org/extras/ai/codeium>

This configuration shows how to enable the Codeium plugin alongside the `saghen/blink.compat` plugin. It implies that these two plugins can be used together, potentially for enhanced completion or text suggestion features.

```lua
opts = nil
```

```lua
{ "codeium.nvim", "saghen/blink.compat" }
```

--------------------------------

### Configure nvim-lspconfig for Rust Language Servers in Neovim

Source: <https://www.lazyvim.org/extras/lang/rust>

This snippet configures nvim-lspconfig to manage language servers for Rust development. It specifically enables the 'bacon_ls' server based on a 'diagnostics' variable and disables 'rust_analyzer' by default. This setup is typically used to integrate with specific Rust tooling or to manage language server configurations within Neovim.

```lua
opts = {
  servers = {
    bacon_ls = {
      enabled = diagnostics == "bacon-ls",
    },
    rust_analyzer = { enabled = false },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      bacon_ls = {
        enabled = diagnostics == "bacon-ls",
      },
      rust_analyzer = { enabled = false },
    },
  },
}
```

--------------------------------

### Update Mason and Mason-LSPConfig Plugins

Source: <https://www.lazyvim.org/news>

This entry highlights the migration of `mason.nvim` and `mason-lspconfig.nvim` to their respective `v2.x` versions. This update is crucial for managing LSP servers and configurations effectively.

```lua
-- Migration to mason.nvim and mason-lspconfig.nvim v2.x
-- No direct code snippet provided, but implies configuration updates.
```

--------------------------------

### Configure mini.files Options

Source: <https://www.lazyvim.org/extras/editor/mini-files>

Defines the basic configuration table for mini.files, including window preview settings and explorer behavior. This snippet is intended for reference when customizing the plugin's appearance and functionality.

```lua
opts = {  
  windows = {  
    preview = true,  
    width_focus = 30,  
    width_preview = 30,  
  },  
  options = {  
    use_as_default_explorer = false,  
  },  
}
```

--------------------------------

### Configure Copilot LSP Settings

Source: <https://www.lazyvim.org/extras/ai/copilot-native>

Defines keybindings for navigating Copilot suggestions and sets up the LSP client handler for status updates and authentication checks.

```lua
opts = {
  servers = {
    copilot = {
      keys = {
        { "<M-]>", function() vim.lsp.inline_completion.select({ count = 1 }) end, desc = "Next Copilot Suggestion", mode = { "i", "n" } },
        { "<M-[>", function() vim.lsp.inline_completion.select({ count = -1 }) end, desc = "Prev Copilot Suggestion", mode = { "i", "n" } },
      },
    },
  },
  setup = {
    copilot = function() 
      vim.schedule(function() vim.lsp.inline_completion.enable() end)
      LazyVim.cmp.actions.ai_accept = function() return vim.lsp.inline_completion.get() end
      if not LazyVim.has_extra("ai.sidekick") then
        vim.lsp.config("copilot", { handlers = { didChangeStatus = function(err, res, ctx) if err then return end; status[ctx.client_id] = res.kind ~= "Normal" and "error" or res.busy and "pending" or "ok"; if res.status == "Error" then LazyVim.error("Please use `:LspCopilotSignIn` to sign in to Copilot") end end } })
      end
    end,
  },
}
```

--------------------------------

### Display Codeium in lualine.nvim Status Line

Source: <https://www.lazyvim.org/extras/ai/codeium>

Integrates Codeium's completion source information into the `lualine.nvim` status line. It adds a representation of the Codeium completion source to the `lualine_x` section of the status line configuration. This is an optional feature that requires both `lualine.nvim` and `codeium.nvim` to be installed.

```lua
opts = function(_, opts)
  table.insert(opts.sections.lualine_x, 2, LazyVim.lualine.cmp_source("codeium"))
end
```

```lua
{
  "nvim-lualine/lualine.nvim",
  optional = true,
  event = "VeryLazy",
  opts = function(_, opts)
    table.insert(opts.sections.lualine_x, 2, LazyVim.lualine.cmp_source("codeium"))
  end,
}
```

--------------------------------

### Configure nvim-dap-ruby

Source: <https://www.lazyvim.org/extras/lang/ruby>

Sets up the Ruby debugger integration for Neovim.

```lua
opts = {}

{
  "suketa/nvim-dap-ruby",
  config = function()
    require("dap-ruby").setup()
  end,
}
```

--------------------------------

### Configure nvim-lspconfig for CMake

Source: <https://www.lazyvim.org/extras/lang/cmake>

Sets up the 'neocmake' language server for nvim-lspconfig, enabling features like code completion, diagnostics, and go-to-definition for CMake files.

```lua
opts = {
  servers = {
    neocmake = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      neocmake = {},
    },
  },
}
```

--------------------------------

### Configure nvim-lspconfig for Clangd Server

Source: <https://www.lazyvim.org/extras/lang/clangd>

This snippet sets up the nvim-lspconfig plugin to manage the Clangd language server. It includes custom keybindings, root markers for project detection, capabilities, and specific command-line arguments for Clangd.

```lua
opts = {
  servers = {
    -- Ensure mason installs the server
    clangd = {
      keys = {
        { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
      },
      root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        "configure.ac", -- AutoTools
        "Makefile",
        "configure.ac",
        "configure.in",
        "config.h.in",
        "meson.build",
        "meson_options.txt",
        "build.ninja",
        ".git",
      },
      capabilities = {
        offsetEncoding = { "utf-16" },
      },
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders",
        "--fallback-style=llvm",
      },
      init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      -- Ensure mason installs the server
      clangd = {
        keys = {
          { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
        },
        root_markers = {
          "compile_commands.json",
          "compile_flags.txt",
          "configure.ac", -- AutoTools
          "Makefile",
          "configure.ac",
          "configure.in",
          "config.h.in",
          "meson.build",
          "meson_options.txt",
          "build.ninja",
          ".git",
        },
        capabilities = {
          offsetEncoding = { "utf-16" },
        },
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          "--function-arg-placeholders",
          "--fallback-style=llvm",
        },
        init_options = {
          usePlaceholders = true,
          completeUnimported = true,
          clangdFileStatus = true,
        },
      },
    },
  },
}
```

--------------------------------

### Configure nvim-dap-ui Interface

Source: <https://www.lazyvim.org/extras/dap/core>

Sets up the nvim-dap-ui plugin for a better debugging experience. It includes keybindings for toggling the UI and evaluating expressions, and configures automatic UI opening/closing based on DAP events.

```lua
{
  "rcarriga/nvim-dap-ui",
  dependencies = { "nvim-neotest/nvim-nio" },
  keys = {
    { "<leader>du", function() require("dapui").toggle({ }) end, desc = "Dap UI" },
    { "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = {"n", "x"} },
  },
  opts = {},
  config = function(_, opts)
    local dap = require("dap")
    local dapui = require("dapui")
    dapui.setup(opts)
    dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open({}) end
    dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close({}) end
    dap.listeners.before.event_exited["dapui_config"] = function() dapui.close({}) end
  end,
}
```

--------------------------------

### Configure litee.nvim Plugin

Source: <https://www.lazyvim.org/extras/util/gh>

This snippet shows the basic configuration for the litee.nvim plugin, which is a dependency for gh.nvim. It specifies that the plugin should be loaded lazily.

```lua
opts = nil

{
  "ldelossa/litee.nvim",
  lazy = true
}
```

--------------------------------

### Configure catppuccin support

Source: <https://www.lazyvim.org/extras/coding/blink>

Enables blink_cmp integration for the catppuccin colorscheme.

```lua
opts = {
  integrations = { blink_cmp = true },
}
```

```lua
{
  "catppuccin",
  optional = true,
  opts = {
    integrations = { blink_cmp = true },
  },
}
```

--------------------------------

### Configure vim-illuminate with Options and Keymaps

Source: <https://www.lazyvim.org/extras/editor/illuminate>

This configuration sets up the vim-illuminate plugin with specific options such as delay and large file handling. It also defines keymaps for navigating between references and integrates with Snacks for toggling illumination.

```lua
opts = {
  delay = 200,
  large_file_cutoff = 2000,
  large_file_overrides = {
    providers = { "lsp" },
  },
}
```

```lua
{
  "RRethy/vim-illuminate",
  event = "LazyFile",
  opts = {
    delay = 200,
    large_file_cutoff = 2000,
    large_file_overrides = {
      providers = { "lsp" },
    },
  },
  config = function(_, opts)
    require("illuminate").configure(opts)

    Snacks.toggle({
      name = "Illuminate",
      get = function()
        return not require("illuminate.engine").is_paused()
      end,
      set = function(enabled)
        local m = require("illuminate")
        if enabled then
          m.resume()
        else
          m.pause()
        end
      end,
    }):map("<leader>ux")

    local function map(key, dir, buffer)
      vim.keymap.set("n", key, function() 
        require("illuminate")["goto_" .. dir .. "_reference"](false)
      end, { desc = dir:sub(1, 1):upper() .. dir:sub(2) .. " Reference", buffer = buffer })
    end

    map("]]", "next")
    map("[[", "prev")

    -- also set it after loading ftplugins, since a lot overwrite [[ and ]]
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        local buffer = vim.api.nvim_get_current_buf()
        map("]]", "next", buffer)
        map("[[", "prev", buffer)
      end,
    })
  end,
  keys = {
    { "]]", desc = "Next Reference" },
    { "[[", desc = "Prev Reference" },
  },
}
```

--------------------------------

### Configure crates.nvim Options

Source: <https://www.lazyvim.org/extras/lang/rust>

Defines the options for crates.nvim, enabling completion and LSP features for Cargo.toml files. The first snippet shows the options table, while the second shows the full plugin specification.

```lua
opts = {
  completion = {
    crates = {
      enabled = true,
    },
  },
  lsp = {
    enabled = true,
    actions = true,
    completion = true,
    hover = true,
  },
}
```

```lua
{
  "Saecki/crates.nvim",
  event = { "BufRead Cargo.toml" },
  opts = {
    completion = {
      crates = {
        enabled = true,
      },
    },
    lsp = {
      enabled = true,
      actions = true,
      completion = true,
      hover = true,
    },
  },
}
```

--------------------------------

### Configure none-ls.nvim for PHP Formatting and Diagnostics

Source: <https://www.lazyvim.org/extras/lang/php>

Integrates 'phpcsfixer' for formatting and 'phpcs' for diagnostics using none-ls.nvim. This provides automated code style enforcement and error checking. This is an optional configuration.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = opts.sources or {}
  table.insert(opts.sources, nls.builtins.formatting.phpcsfixer)
  table.insert(opts.sources, nls.builtins.diagnostics.phpcs)
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = opts.sources or {}
    table.insert(opts.sources, nls.builtins.formatting.phpcsfixer)
    table.insert(opts.sources, nls.builtins.diagnostics.phpcs)
  end,
}
```

--------------------------------

### Configure nvim-lspconfig for Gleam

Source: <https://www.lazyvim.org/extras/lang/gleam>

This snippet sets up the nvim-lspconfig plugin to enable the Gleam language server. This provides features like code completion, diagnostics, and go-to-definition for Gleam projects.

```lua
opts = {
  servers = {
    gleam = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      gleam = {},
    },
  },
}
```

--------------------------------

### Configure telescope-terraform.nvim for Telescope integration

Source: <https://www.lazyvim.org/extras/lang/terraform>

This configuration sets up the telescope-terraform.nvim plugin, enabling Telescope integration for Terraform. It loads the 'terraform' extension for Telescope when it's available, providing enhanced search and navigation capabilities for Terraform code.

```lua
opts = {}
```

```lua
{
  "cappyzawa/telescope-terraform.nvim",
  ft = { "terraform", "hcl" },
  config = function()
    LazyVim.on_load("telescope.nvim", function() 
      require("telescope").load_extension("terraform") 
    end)
  end,
}
```

--------------------------------

### Configure dashboard-nvim options

Source: <https://www.lazyvim.org/extras/ui/dashboard-nvim>

Defines the dashboard layout, including the ASCII logo, menu items with associated actions, and a footer displaying plugin load time. It also includes an autocommand to ensure the dashboard displays correctly after closing the Lazy plugin manager.

```lua
opts = function()  
  local logo = [[  
       ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z  
       ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z      
       ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z         
       ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z           
       ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║             
       ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝             
  ]]  
  
  logo = string.rep("\n", 8) .. logo .. "\n\n"  
  
  local opts = {  
    theme = "doom",  
    hide = {  
      statusline = false,  
    },  
    config = {  
      header = vim.split(logo, "\n"),  
      center = {  
        { action = 'lua LazyVim.pick()()',                           desc = " Find File",       icon = " ", key = "f" },  
        { action = "ene | startinsert",                              desc = " New File",        icon = " ", key = "n" },  
        { action = 'lua LazyVim.pick("oldfiles")()',                 desc = " Recent Files",    icon = " ", key = "r" },  
        { action = 'lua LazyVim.pick("live_grep")()',                desc = " Find Text",       icon = " ", key = "g" },  
        { action = 'lua LazyVim.pick.config_files()()',              desc = " Config",          icon = " ", key = "c" },  
        { action = 'lua require("persistence").load()',              desc = " Restore Session", icon = " ", key = "s" },  
        { action = "LazyExtras",                                     desc = " Lazy Extras",     icon = " ", key = "x" },  
        { action = "Lazy",                                           desc = " Lazy",            icon = "󰒲 ", key = "l" },  
        { action = function() vim.api.nvim_input("<cmd>qa<cr>") end, desc = " Quit",            icon = " ", key = "q" },  
      },  
      footer = function()  
        local stats = require("lazy").stats()  
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)  
        return { "⚡ Neovim loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms" }  
      end,  
    },  
  }  
  
  for _, button in ipairs(opts.config.center) do  
    button.desc = button.desc .. string.rep(" ", 43 - #button.desc)  
    button.key_format = "  %s"  
  end  
  
  if vim.o.filetype == "lazy" then  
    vim.api.nvim_create_autocmd("WinClosed", {  
      pattern = tostring(vim.api.nvim_get_current_win()),  
      once = true,  
      callback = function()  
        vim.schedule(function()  
          vim.api.nvim_exec_autocmds("UIEnter", { group = "dashboard" })  
        end)  
      end,  
    })  
  end  
  
  return opts  
end
```

--------------------------------

### Configure neotest for PHP Testing Adapters

Source: <https://www.lazyvim.org/extras/lang/php>

Sets up neotest with adapters for 'neotest-pest' and 'neotest-phpunit', including specific configurations like root ignore files. This enables comprehensive PHP test execution within Neovim. This is an optional configuration.

```lua
opts = {
  adapters = {
    "neotest-pest",
    ["neotest-phpunit"] = {
      root_ignore_files = { "tests/Pest.php" },
    },
  },
}
```

```lua
{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "V13Axel/neotest-pest",
    "olimorris/neotest-phpunit",
  },
  opts = {
    adapters = {
      "neotest-pest",
      ["neotest-phpunit"] = {
        root_ignore_files = { "tests/Pest.php" },
      },
    },
  },
}
```

--------------------------------

### Configure outline.nvim Options

Source: <https://www.lazyvim.org/extras/editor/outline>

Sets up the default options for the outline.nvim plugin, including symbol icons and keymaps. It merges default symbols with LazyVim's kind filter and defines navigation keybindings.

```lua
opts = function()  
  local defaults = require("outline.config").defaults  
  local opts = {  
    symbols = {  
      icons = {},  
      filter = vim.deepcopy(LazyVim.config.kind_filter),  
    },  
    keymaps = {  
      up_and_jump = "<up>",  
      down_and_jump = "<down>",  
    },  
  }  
  
  for kind, symbol in pairs(defaults.symbols.icons) do  
    opts.symbols.icons[kind] = {  
      icon = LazyVim.config.icons.kinds[kind] or symbol.icon,  
      hl = symbol.hl,  
    }  
  end  
  return opts  
end  

```

--------------------------------

### Configure Ruby LSP and Formatter Options

Source: <https://www.lazyvim.org/extras/lang/ruby>

Sets global variables to define the preferred LSP server and formatter for Ruby development.

```lua
-- LSP Server to use for Ruby.
-- Set to "solargraph" to use solargraph instead of ruby_lsp.
vim.g.lazyvim_ruby_lsp = "ruby_lsp"
vim.g.lazyvim_ruby_formatter = "rubocop"
```

--------------------------------

### Initialize Fzf-Lua Plugin

Source: <https://www.lazyvim.org/extras/editor/fzf>

Basic plugin declaration for fzf-lua within the LazyVim plugin manager.

```lua
{ "fzf-lua" }
```

--------------------------------

### Configure neotest-elixir Plugin

Source: <https://www.lazyvim.org/extras/lang/elixir>

Sets up the neotest-elixir plugin for running Elixir tests directly from Neovim. This snippet shows the basic configuration, setting opts to nil for default behavior.

```lua
opts = nil
```

```lua
{
  "jfpedroza/neotest-elixir",
}
```

--------------------------------

### Configure yanky.nvim Options (Lua)

Source: <https://www.lazyvim.org/extras/coding/yanky>

Sets the default options for yanky.nvim, including synchronization with the system clipboard based on SSH connection status and highlight timer duration. This configuration is applied when the plugin is loaded.

```lua
opts = {
  system_clipboard = {
    sync_with_ring = not vim.env.SSH_CONNECTION,
  },
  highlight = { timer = 150 },
}
```

--------------------------------

### Configure Go Testing with neotest-golang

Source: <https://www.lazyvim.org/extras/lang/go>

Integrates neotest-golang for running Go tests. The provided configuration sets debugging for Go tests to be enabled.

```lua
opts = nil
```

```lua
{ "fredrikaverpil/neotest-golang" }
```

--------------------------------

### Configure neoconf.nvim plugin specification

Source: <https://www.lazyvim.org/extras/lsp/neoconf>

Provides the standalone plugin specification for neoconf.nvim. It is configured to trigger on the Neoconf command with default options.

```lua
{
  "folke/neoconf.nvim",
  cmd = "Neoconf",
  opts = {},
}
```

--------------------------------

### Configure Code Actions and Formatting with none-ls.nvim

Source: <https://www.lazyvim.org/extras/lang/go>

Sets up the none-ls.nvim plugin to provide code actions and formatting for Go. It integrates tools like gomodifytags, impl, goimports, and gofumpt.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.code_actions.gomodifytags,
    nls.builtins.code_actions.impl,
    nls.builtins.formatting.goimports,
    nls.builtins.formatting.gofumpt,
  })
end
```

```lua
{ "nvimtools/none-ls.nvim", optional = true, dependencies = { { "mason-org/mason.nvim", opts = { ensure_installed = { "gomodifytags", "impl" } } } }, opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.code_actions.gomodifytags,
      nls.builtins.code_actions.impl,
      nls.builtins.formatting.goimports,
      nls.builtins.formatting.gofumpt,
    })
  end }
```

--------------------------------

### Configure nvim-jdtls for Java Development

Source: <https://www.lazyvim.org/extras/lang/java>

Sets up the nvim-jdtls plugin for Java development, including project root detection, workspace configuration, and integration with debugging tools. It handles Java language server initialization and options.

```lua
opts = function()  
  local cmd = { vim.fn.exepath("jdtls") }  
  if LazyVim.has("mason.nvim") then  
    local lombok_jar = vim.fn.expand("$MASON/share/jdtls/lombok.jar")  
    table.insert(cmd, string.format("--jvm-arg=-javaagent:%s", lombok_jar))  
  end  
  return {  
    root_dir = function(path)  
      return vim.fs.root(path, vim.lsp.config.jdtls.root_markers)  
    end,  
  
    -- How to find the project name for a given root dir.  
    project_name = function(root_dir)  
      return root_dir and vim.fs.basename(root_dir)  
    end,  
  
    -- Where are the config and workspace dirs for a project?  
    jdtls_config_dir = function(project_name)  
      return vim.fn.stdpath("cache") .. "/jdtls/" .. project_name .. "/config"  
    end,  
    jdtls_workspace_dir = function(project_name)  
      return vim.fn.stdpath("cache") .. "/jdtls/" .. project_name .. "/workspace"  
    end,  
  
    -- How to run jdtls. This can be overridden to a full java command-line  
    -- if the Python wrapper script doesn't suffice.  
    cmd = cmd,  
    full_cmd = function(opts)  
      local fname = vim.api.nvim_buf_get_name(0)  
      local root_dir = opts.root_dir(fname)  
      local project_name = opts.project_name(root_dir)  
      local cmd = vim.deepcopy(opts.cmd)  
      if project_name then  
        vim.list_extend(cmd, {  
          "-configuration",  
          opts.jdtls_config_dir(project_name),  
          "-data",  
          opts.jdtls_workspace_dir(project_name),  
        })  
      end  
      return cmd  
    end,  
  
    -- These depend on nvim-dap, but can additionally be disabled by setting false here.  
    dap = { hotcodereplace = "auto", config_overrides = {} },  
    -- Can set this to false to disable main class scan, which is a performance killer for large project  
    dap_main = {},  
    test = true,  
    settings = {  
      java = {  
        inlayHints = {  
          parameterNames = {  
            enabled = "all",  
          },  
        },  
      },  
    },  
  }  
end  
```

```lua
{
  "mfussenegger/nvim-jdtls",
  dependencies = { "folke/which-key.nvim" },
  ft = java_filetypes,
  opts = function()
    local cmd = { vim.fn.exepath("jdtls") }
    if LazyVim.has("mason.nvim") then
      local lombok_jar = vim.fn.expand("$MASON/share/jdtls/lombok.jar")
      table.insert(cmd, string.format("--jvm-arg=-javaagent:%s", lombok_jar))
    end
    return {
      root_dir = function(path)
        return vim.fs.root(path, vim.lsp.config.jdtls.root_markers)
      end,

      -- How to find the project name for a given root dir.
      project_name = function(root_dir)
        return root_dir and vim.fs.basename(root_dir)
      end,

      -- Where are the config and workspace dirs for a project?
      jdtls_config_dir = function(project_name)
        return vim.fn.stdpath("cache") .. "/jdtls/" .. project_name .. "/config"
      end,
      jdtls_workspace_dir = function(project_name)
        return vim.fn.stdpath("cache") .. "/jdtls/" .. project_name .. "/workspace"
      end,

      -- How to run jdtls. This can be overridden to a full java command-line
      -- if the Python wrapper script doesn't suffice.
      cmd = cmd,
      full_cmd = function(opts)
        local fname = vim.api.nvim_buf_get_name(0)
        local root_dir = opts.root_dir(fname)
        local project_name = opts.project_name(root_dir)
        local cmd = vim.deepcopy(opts.cmd)
        if project_name then
          vim.list_extend(cmd, {
            "-configuration",
            opts.jdtls_config_dir(project_name),
            "-data",
            opts.jdtls_workspace_dir(project_name),
          })
        end
        return cmd
      end,

      -- These depend on nvim-dap, but can additionally be disabled by setting false here.
      dap = { hotcodereplace = "auto", config_overrides = {} },
      -- Can set this to false to disable main class scan, which is a performance killer for large project
      dap_main = {},
      test = true,
      settings = {
        java = {
          inlayHints = {
            parameterNames = {
              enabled = "all",
            },
          },
        },
      },
    }
  end,
  config = function(_, opts)
    -- Find the extra bundles that should be passed on the jdtls command-line
    -- if nvim-dap is enabled with java debug/test.
    local bundles = {} ---@type string[]
    if LazyVim.has("mason.nvim") then
      local mason_registry = require("mason-registry")
      if opts.dap and LazyVim.has("nvim-dap") and mason_registry.is_installed("java-debug-adapter") then
        bundles = vim.fn.glob("$MASON/share/java-debug-adapter/com.microsoft.java.debug.plugin-*jar", false, true)
        -- java-test also depends on java-debug-adapter.

```

--------------------------------

### Configure nvim-lspconfig Servers for Python

Source: <https://www.lazyvim.org/extras/lang/python>

Configures specific LSP servers for Python, including ruff and ruff_lsp. It allows setting custom command environment variables and initialization options for the ruff server, and disables hover provider in favor of Pyright.

```lua
opts = {
  servers = {
    ruff = {
      cmd_env = { RUFF_TRACE = "messages" },
      init_options = {
        settings = {
          logLevel = "error",
        },
      },
    },
    ruff_lsp = {},
  },
  setup = {
    [ruff] = function()
      Snacks.util.lsp.on({ name = ruff }, function(_, client)
        -- Disable hover in favor of Pyright
        client.server_capabilities.hoverProvider = false
      end)
    end,
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ruff = {
        cmd_env = { RUFF_TRACE = "messages" },
        init_options = {
          settings = {
            logLevel = "error",
          },
        },
      },
      ruff_lsp = {},
    },
    setup = {
      [ruff] = function()
        Snacks.util.lsp.on({ name = ruff }, function(_, client)
          -- Disable hover in favor of Pyright
          client.server_capabilities.hoverProvider = false
        end)
      end,
    },
  },
}
```

--------------------------------

### Configure blink.cmp for Dadbod Completion

Source: <https://www.lazyvim.org/extras/lang/sql>

This configuration sets up blink.cmp to use 'dadbod' as a completion source. It specifies the default source and maps 'dadbod' to use the 'vim_dadbod_completion.blink' module. This requires both blink.cmp and vim-dadbod-completion plugins.

```lua
opts = {
  sources = {
    default = { "dadbod" },
    providers = {
      dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
    },
  },
}
```

```lua
{
  "saghen/blink.cmp",
  optional = true,
  opts = {
    sources = {
      default = { "dadbod" },
      providers = {
        dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
      },
    },
  },
  dependencies = {
    "kristijanhusak/vim-dadbod-completion",
  },
}
```

--------------------------------

### Configure nvim-dap for Scala debugging

Source: <https://www.lazyvim.org/extras/lang/scala>

Sets up debug configurations for Scala, enabling launch options for running files or test targets via Metals.

```lua
opts = function()
  local dap = require("dap")
  dap.configurations.scala = {
    { type = "scala", request = "launch", name = "RunOrTest", metals = { runType = "runOrTestFile" } },
    { type = "scala", request = "launch", name = "Test Target", metals = { runType = "testTarget" } },
  }
end
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  opts = function() ... end
}
```

--------------------------------

### Configure conform.nvim for Nix formatting

Source: <https://www.lazyvim.org/extras/lang/nix>

Integrates conform.nvim to format Nix files using the 'nixfmt' formatter. This is an optional configuration that allows automatic code formatting upon saving files.

```lua
opts = {
  formatters_by_ft = {
    nix = { "nixfmt" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      nix = { "nixfmt" },
    },
  },
}
```

--------------------------------

### Configure Fzf-lua Keymaps and Image Previewers

Source: <https://www.lazyvim.org/extras/editor/fzf>

Sets up custom keybindings for navigation and root directory toggling. It also dynamically detects available system tools to enable image previews for various file types.

```lua
config.defaults.keymap.builtin["<c-f>"] = "preview-page-down"
config.defaults.keymap.builtin["<c-b>"] = "preview-page-up"

local img_previewer ---@type string[]?
for _, v in ipairs({
  { cmd = "ueberzug", args = {} },
  { cmd = "chafa", args = { "{file}", "--format=symbols" } },
  { cmd = "viu", args = { "-b" } },
}) do
  if vim.fn.executable(v.cmd) == 1 then
    img_previewer = vim.list_extend({ v.cmd }, v.args)
    break
  end
end
```

--------------------------------

### Enable noice.nvim integration

Source: <https://www.lazyvim.org/extras/editor/inc-rename>

Configures the optional noice.nvim plugin to support inc-rename integration via the presets table.

```lua
opts = {
  presets = { inc_rename = true },
}
```

```lua
{
  "folke/noice.nvim",
  optional = true,
  opts = {
    presets = { inc_rename = true },
  },
}
```

--------------------------------

### Configure persistence.nvim Session Management

Source: <https://www.lazyvim.org/plugins/util>

Sets up the persistence.nvim plugin for session management, which saves open buffers and window arrangements. It defines keybindings for restoring, selecting, and managing sessions.

```lua
{
  "folke/persistence.nvim",
  event = "BufReadPre",
  opts = {},
  -- stylua: ignore
  keys = {
    { "<leader>qs", function() require("persistence").load() end, desc = "Restore Session" },
    { "<leader>qS", function() require("persistence").select() end,desc = "Select Session" },
    { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore Last Session" },
    { "<leader>qd", function() require("persistence").stop() end, desc = "Don't Save Current Session" },
  },
}
```

--------------------------------

### Integrate edgy.nvim with outline.nvim

Source: <https://www.lazyvim.org/extras/editor/outline>

Sets up the edgy.nvim plugin to integrate with outline.nvim, adding an 'Outline' panel to the right sidebar. It includes a check to ensure edgy.nvim is imported before outline.nvim to prevent display issues.

```lua
opts = function(_, opts)  
  local edgy_idx = LazyVim.plugin.extra_idx("ui.edgy")  
  local symbols_idx = LazyVim.plugin.extra_idx("editor.outline")  
  
  if edgy_idx and edgy_idx > symbols_idx then  
    LazyVim.warn(  
      "The `edgy.nvim` extra must be **imported** before the `outline.nvim` extra to work properly.",  
      { title = "LazyVim" }  
    )  
  end  
  
  opts.right = opts.right or {}  
  table.insert(opts.right, {  
    title = "Outline",  
    ft = "Outline",  
    pinned = true,  
    open = "Outline",  
  })  
end  

```

--------------------------------

### Manage Quickfix and Location Lists in Vim

Source: <https://www.lazyvim.org/configuration/general>

Provides keybindings to open, close, and navigate through Vim's quickfix and location lists. It uses `vim.fn.getqflist` and `vim.cmd` to interact with these lists, with error handling for notifications.

```lua
vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Location List" })

-- quickfix list
map("n", "<leader>xq", function()
  local success, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
  if not success and err then
    vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Quickfix List" })

map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })
```

--------------------------------

### Configure nvim-lspconfig for Sidekick

Source: <https://www.lazyvim.org/extras/ai/sidekick>

Configures the copilot language server within nvim-lspconfig based on Sidekick's NES settings. It checks if NES is enabled before injecting the copilot server configuration.

```lua
opts = function(_, opts)  
  local sk = LazyVim.opts("sidekick.nvim") ---@type sidekick.Config|{}  
  if vim.tbl_get(sk, "nes", "enabled") ~= false then  
    opts.servers = opts.servers or {}  
    opts.servers.copilot = opts.servers.copilot or {}  
  end  
end
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    local sk = LazyVim.opts("sidekick.nvim") ---@type sidekick.Config|{}
    if vim.tbl_get(sk, "nes", "enabled") ~= false then
      opts.servers = opts.servers or {}
      opts.servers.copilot = opts.servers.copilot or {}
    end
  end,
}
```

--------------------------------

### Configure todo-comments.nvim for Comment Navigation

Source: <https://www.lazyvim.org/plugins/editor>

This configuration sets up todo-comments.nvim to find and list TODO, HACK, BUG comments. It includes keymaps for jumping between comments and integrating with Trouble and Telescope UIs.

```lua
opts = {}  
```

```lua
{
  "folke/todo-comments.nvim",
  cmd = { "TodoTrouble", "TodoTelescope" },
  event = "LazyFile",
  opts = {},
  -- stylua: ignore
  keys = {
    { "]t", function() require("todo-comments").jump_next() end, desc = "Next Todo Comment" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous Todo Comment" },
    { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Todo (Trouble)" },
    { "<leader>xT", "<cmd>Trouble todo toggle filter = {tag = {TODO,FIX,FIXME}}<cr>", desc = "Todo/Fix/Fixme (Trouble)" },
    { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Todo" },
    { "<leader>sT", "<cmd>TodoTelescope keywords=TODO,FIX,FIXME<cr>", desc = "Todo/Fix/Fixme" },
  },
}
```

--------------------------------

### Configure flash.nvim Jump Action (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

This Lua configuration snippet sets up the flash.nvim plugin, specifically defining an action for the 'flash' command within the snacks picker. It customizes the jump behavior to move to the selected item in the picker list.

```lua
opts = nil  

```

```lua
{ 
  "folke/flash.nvim", 
  optional = true, 
  specs = { 
    { 
      "folke/snacks.nvim", 
      opts = { 
        picker = { 
          win = { 
            input = { 
              keys = { 
                ["<a-s>"] = { "flash", mode = { "n", "i" } }, 
                ["s"] = { "flash" }, 
              }, 
            }, 
          }, 
          actions = { 
            flash = function(picker) 
              require("flash").jump({ 
                pattern = "^", 
                label = { after = { 0, 0 } }, 
                search = { 
                  mode = "search", 
                  exclude = { 
                    function(win) 
                      return vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "snacks_picker_list" 
                    end, 
                  }, 
                }, 
                action = function(match) 
                  local idx = picker.list:row2idx(match.pos[1]) 
                  picker.list:_move(idx, true, true) 
                end, 
              }) 
            end, 
          }, 
        }, 
      }, 
    }, 
  }, 
}  

```

--------------------------------

### Configure LazyVim Colorscheme

Source: <https://www.lazyvim.org/configuration>

Demonstrates how to set the colorscheme for LazyVim by providing a plugin specification. The `colorscheme` option can accept a string name or a function to load the scheme.

```lua
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    }
  }
}

```

--------------------------------

### Configure Oxc LSP Servers with nvim-lspconfig

Source: <https://www.lazyvim.org/extras/lang/typescript/oxc>

Configures the oxlint language server and disables the oxfmt server in favor of conform.nvim. This ensures proper linting while avoiding formatting conflicts.

```lua
opts = { servers = { oxlint = {}, oxfmt = { enabled = false }, }, }
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      oxlint = {},
      oxfmt = { enabled = false },
    },
  },
}
```

--------------------------------

### Configure conform.nvim for Kotlin

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Sets up conform.nvim to use ktlint as the formatter for Kotlin files. This is an optional plugin for code formatting.

```lua
opts = {
  formatters_by_ft = { kotlin = { "ktlint" } },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = { kotlin = { "ktlint" } },
  },
}
```

--------------------------------

### Configure nvim-lint for Markdown

Source: <https://www.lazyvim.org/extras/lang/markdown>

Sets up nvim-lint to use markdownlint-cli2 for Markdown filetypes.

```lua
opts = {
  linters_by_ft = {
    markdown = { "markdownlint-cli2" },
  },
}
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      markdown = { "markdownlint-cli2" },
    },
  },
}
```

--------------------------------

### Configure cmp-r completion

Source: <https://www.lazyvim.org/extras/lang/r>

Configuration for the cmp-r completion source plugin.

```lua
opts = nil
```

```lua
{ "R-nvim/cmp-r" }
```

--------------------------------

### Configure haskell-tools.nvim for Haskell Development

Source: <https://www.lazyvim.org/extras/lang/haskell>

Sets up the haskell-tools.nvim plugin, providing features like Hoogle integration, code evaluation, and REPL management. It defines keybindings for common Haskell development tasks.

```lua
opts = nil
```

```lua
{
  "mrcjkb/haskell-tools.nvim",
  version = false,
  ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  keys = {
    {
      "<localleader>e",
      "<cmd>HlsEvalAll<cr>",
      ft = "haskell",
      desc = "Evaluate All",
    },
    {
      "<localleader>h",
      function()
        require("haskell-tools").hoogle.hoogle_signature()
      end,
      ft = "haskell",
      desc = "Hoogle Signature",
    },
    {
      "<localleader>r",
      function()
        require("haskell-tools").repl.toggle()
      end,
      ft = "haskell",
      desc = "REPL (Package)",
    },
    {
      "<localleader>R",
      function()
        require("haskell-tools").repl.toggle(vim.api.nvim_buf_get_name(0))
      end,
      ft = "haskell",
      desc = "REPL (Buffer)",
    },
  },
}
```

--------------------------------

### Configure LSP Keybindings in LazyVim

Source: <https://www.lazyvim.org/extras/editor/telescope>

Defines custom keybindings for LSP operations using Telescope integration. This configuration applies to all servers and requires the telescope.nvim plugin.

```lua
opts = {  
  servers = {  
    ["*"] = {  
      -- stylua: ignore  
      keys = {  
        { "gd", function() require("telescope.builtin").lsp_definitions({ reuse_win = true }) end, desc = "Goto Definition", has = "definition" },  
        { "gr", "<cmd>Telescope lsp_references<cr>", desc = "References", nowait = true },  
        { "gI", function() require("telescope.builtin").lsp_implementations({ reuse_win = true }) end, desc = "Goto Implementation" },  
        { "gy", function() require("telescope.builtin").lsp_type_definitions({ reuse_win = true }) end, desc = "Goto T[y]pe Definition" },  
      },  
    },  
  },  
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ["*"] = {
        -- stylua: ignore
        keys = {
          { "gd", function() require("telescope.builtin").lsp_definitions({ reuse_win = true }) end, desc = "Goto Definition", has = "definition" },
          { "gr", "<cmd>Telescope lsp_references<cr>", desc = "References", nowait = true },
          { "gI", function() require("telescope.builtin").lsp_implementations({ reuse_win = true }) end, desc = "Goto Implementation" },
          { "gy", function() require("telescope.builtin").lsp_type_definitions({ reuse_win = true }) end, desc = "Goto T[y]pe Definition" },
        },
      },
    },
  },
}
```

--------------------------------

### Configure Kotlin Debugger for nvim-dap

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Sets up the Kotlin debugger adapter and configurations for nvim-dap. It defines how to launch a new debugging session for a file or attach to an existing one. This requires the 'kotlin-debug-adapter' executable to be available.

```lua
opts = function()  
  local dap = require("dap")  
  if not dap.adapters.kotlin then  
    dap.adapters.kotlin = {  
      type = "executable",  
      command = "kotlin-debug-adapter",  
      options = { auto_continue_if_many_stopped = false },  
    }  
  end  
  
  dap.configurations.kotlin = {  
    {  
      type = "kotlin",  
      request = "launch",  
      name = "This file",  
      -- may differ, when in doubt, whatever your project structure may be,  
      -- it has to correspond to the class file located at `build/classes/`  
      -- and of course you have to build before you debug  
      mainClass = function()  
        local root = vim.fs.find("src", { path = vim.uv.cwd(), upward = true, stop = vim.env.HOME })[1] or ""  
        local fname = vim.api.nvim_buf_get_name(0)  
        -- src/main/kotlin/websearch/Main.kt -> websearch.MainKt  
        return fname:gsub(root, ""):gsub("main/kotlin/", ""):gsub(".kt", "Kt"):gsub("/", "."):sub(2, -1)  
      end,  
      projectRoot = "${workspaceFolder}",  
      jsonLogFile = "",  
      enableJsonLogging = false,  
    },  
    {  
      -- Use this for unit tests  
      -- First, run  
      -- ./gradlew --info cleanTest test --debug-jvm  
      -- then attach the debugger to it  
      type = "kotlin",  
      request = "attach",  
      name = "Attach to debugging session",  
      port = 5005,  
      args = {},  
      projectRoot = vim.fn.getcwd,  
      hostName = "localhost",  
      timeout = 2000,  
    },  
  }  
end  

```

--------------------------------

### Configure conform.nvim for Solidity Formatting

Source: <https://www.lazyvim.org/extras/lang/solidity>

This snippet configures the conform.nvim plugin to use 'forge_fmt' as the formatter for Solidity files. This is an optional configuration that enhances code consistency.

```lua
opts = {
  formatters_by_ft = {
    solidity = { "forge_fmt" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      solidity = { "forge_fmt" },
    },
  },
}
```

--------------------------------

### Configure none-ls.nvim for Markdown linting

Source: <https://www.lazyvim.org/extras/lang/markdown>

Integrates markdownlint_cli2 into none-ls.nvim sources.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.diagnostics.markdownlint_cli2,
  })
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.diagnostics.markdownlint_cli2,
    })
  end,
}
```

--------------------------------

### Configure Black with none-ls.nvim

Source: <https://www.lazyvim.org/extras/formatting/black>

Integrates Black as a formatting source within the none-ls.nvim plugin architecture.

```lua
opts = function(_, opts) local nls = require("null-ls") opts.sources = opts.sources or {} table.insert(opts.sources, nls.builtins.formatting.black) end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = opts.sources or {}
    table.insert(opts.sources, nls.builtins.formatting.black)
  end,
}
```

--------------------------------

### Configure mini.move Plugin (Lua)

Source: <https://www.lazyvim.org/extras/editor/mini-move>

This code demonstrates how to add the 'nvim-mini/mini.move' plugin to your Neovim configuration using the Lazy package manager. It specifies the 'VeryLazy' event for loading and includes an empty 'opts' table for configuration.

```lua
{
  "nvim-mini/mini.move",
  event = "VeryLazy",
  opts = {},
}

```

--------------------------------

### Configure Telescope Options and Mappings

Source: <https://www.lazyvim.org/extras/editor/telescope>

This Lua snippet defines the configuration options for Telescope, including custom file-finding commands based on system executables and custom key mappings for integration with Trouble.nvim and file filtering.

```lua
opts = function()  
  local actions = require("telescope.actions")  
  
  local open_with_trouble = function(...)  
    return require("trouble.sources.telescope").open(...)  
  end  
  local find_files_no_ignore = function()  
    local action_state = require("telescope.actions.state")  
    local line = action_state.get_current_line()  
    LazyVim.pick("find_files", { no_ignore = true, default_text = line })()  
  end  
  local find_files_with_hidden = function()  
    local action_state = require("telescope.actions.state")  
    local line = action_state.get_current_line()  
    LazyVim.pick("find_files", { hidden = true, default_text = line })()  
  end  
  
  local function find_command()  
    if 1 == vim.fn.executable("rg") then  
      return { "rg", "--files", "--color", "never", "-g", "!.git" }  
    elseif 1 == vim.fn.executable("fd") then  
      return { "fd", "--type", "f", "--color", "never", "-E", ".git" }  
    elseif 1 == vim.fn.executable("fdfind") then  
      return { "fdfind", "--type", "f", "--color", "never", "-E", ".git" }  
    elseif 1 == vim.fn.executable("find") and vim.fn.has("win32") == 0 then  
      return { "find", ".", "-type", "f" }  
    elseif 1 == vim.fn.executable("where") then  
      return { "where", "/r", ".", "*" }  
    end  
  end  
  
  return {  
    defaults = {  
      prompt_prefix = " ",  
      selection_caret = " ",  
      get_selection_window = function()  
        local wins = vim.api.nvim_list_wins()  
        table.insert(wins, 1, vim.api.nvim_get_current_win())  
        for _, win in ipairs(wins) do  
          local buf = vim.api.nvim_win_get_buf(win)  
          if vim.bo[buf].buftype == "" then  
            return win  
          end  
        end  
        return 0  
      end,  
      mappings = {  
        i = {  
          ["<c-t>"] = open_with_trouble,  
          ["<a-t>"] = open_with_trouble,  
          ["<a-i>"] = find_files_no_ignore,  
          ["<a-h>"] = find_files_with_hidden,  
          ["<C-Down>"] = actions.cycle_history_next,  
          ["<C-Up>"] = actions.cycle_history_prev,  
          ["<C-f>"] = actions.preview_scrolling_down,  
          ["<C-b>"] = actions.preview_scrolling_up,  
        },  
        n = {  
          ["q"] = actions.close,  
        },  
      },  
    },  
    pickers = {  
      find_files = {  
        find_command = find_command,  
        hidden = true,  
      },  
    },  
  }  
end
```

--------------------------------

### Register dashboard-nvim in Lazy.nvim

Source: <https://www.lazyvim.org/extras/ui/dashboard-nvim>

Shows how to include dashboard-nvim in the plugin manager specification, ensuring it is not lazy-loaded to correctly handle stdin.

```lua
{
  "nvimdev/dashboard-nvim",
  lazy = false,
  opts = function() 
    -- Configuration logic here
  end
}
```

--------------------------------

### Configure terraformls server with nvim-lspconfig

Source: <https://www.lazyvim.org/extras/lang/terraform>

This configuration sets up the 'terraformls' language server using the nvim-lspconfig plugin. It enables features like autocompletion, diagnostics, and go-to-definition for Terraform files.

```lua
opts = {
  servers = {
    terraformls = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      terraformls = {},
    },
  },
}
```

--------------------------------

### Configure edgy.nvim Window Layouts (Lua)

Source: <https://www.lazyvim.org/extras/ui/edgy>

Defines the default window layouts for edgy.nvim, including bottom, left, and right panels. It also sets up keybindings for resizing windows and dynamically adds support for plugins like neo-tree and trouble based on their availability and configuration.

```lua
opts = function()  
  local opts = {  
    bottom = {  
      {  
        ft = "toggleterm",  
        size = { height = 0.4 },  
        filter = function(buf, win)  
          return vim.api.nvim_win_get_config(win).relative == ""  
        end,  
      },
      {
        ft = "noice",
        size = { height = 0.4 },
        filter = function(buf, win) 
          return vim.api.nvim_win_get_config(win).relative == ""
        end,
      },
      "Trouble",
      { ft = "qf", title = "QuickFix" },
      {
        ft = "help",
        size = { height = 20 },
        filter = function(buf)
          return vim.bo[buf].buftype == "help"
        end,
      },
      { title = "Spectre", ft = "spectre_panel", size = { height = 0.4 } },
      { title = "Neotest Output", ft = "neotest-output-panel", size = { height = 15 } },
    },
    left = {
      { title = "Neotest Summary", ft = "neotest-summary" },
      -- "neo-tree",
    },
    right = {
      { title = "Grug Far", ft = "grug-far", size = { width = 0.4 } },
    },
    keys = {
      -- increase width
      ["<c-Right>"] = function(win)
        win:resize("width", 2)
      end,
      -- decrease width
      ["<c-Left>"] = function(win)
        win:resize("width", -2)
      end,
      -- increase height
      ["<c-Up>"] = function(win)
        win:resize("height", 2)
      end,
      -- decrease height
      ["<c-Down>"] = function(win)
        win:resize("height", -2)
      end,
    },
  }

  if LazyVim.has("neo-tree.nvim") then
    local pos = {
      filesystem = "left",
      buffers = "top",
      git_status = "right",
      document_symbols = "bottom",
      diagnostics = "bottom",
    }
    local sources = LazyVim.opts("neo-tree.nvim").sources or {}
    for i, v in ipairs(sources) do
      table.insert(opts.left, i, {
        title = "Neo-Tree " .. v:gsub("_", " "):gsub("^%l", string.upper),
        ft = "neo-tree",
        filter = function(buf)
          return vim.b[buf].neo_tree_source == v
        end,
        pinned = true,
        open = function()
          vim.cmd(("Neotree show position=%s %s dir=%s"):format(pos[v] or "bottom", v, LazyVim.root()))
        end,
      })
    end
  end

  -- trouble
  for _, pos in ipairs({ "top", "bottom", "left", "right" }) do
    opts[pos] = opts[pos] or {}
    table.insert(opts[pos], {
      ft = "trouble",
      filter = function(_buf, win)
        return vim.w[win].trouble
          and vim.w[win].trouble.position == pos
          and vim.w[win].trouble.type == "split"
          and vim.w[win].trouble.relative == "editor"
          and not vim.w[win].trouble_preview
      end,
    })
  end

  -- snacks terminal
  for _, pos in ipairs({ "top", "bottom", "left", "right" }) do
    opts[pos] = opts[pos] or {}
    table.insert(opts[pos], {
      ft = "snacks_terminal",
      size = { height = 0.4 },
      title = "%{b:snacks_terminal.id}: %{b:term_title}",
      filter = function(_buf, win)
        return vim.w[win].snacks_win
          and vim.w[win].snacks_win.position == pos
          and vim.w[win].snacks_win.relative == "editor"
          and not vim.w[win].trouble_preview
      end,
    })
  end
  return opts
end
```

--------------------------------

### Configure Neotest Options

Source: <https://www.lazyvim.org/extras/test/core>

Defines the base configuration table for Neotest, including adapter settings, status indicators, and custom quickfix window handling.

```lua
opts = { adapters = {}, status = { virtual_text = true }, output = { open_on_run = true }, quickfix = { open = function() if LazyVim.has("trouble.nvim") then require("trouble").open({ mode = "quickfix", focus = false }) else vim.cmd("copen") end end, }, }
```

--------------------------------

### Configure nvim-lspconfig for Thrift Language Server

Source: <https://www.lazyvim.org/extras/lang/thrift>

This snippet shows how to configure the nvim-lspconfig plugin to enable the Thrift Language Server Protocol (LSP) support. This provides features like autocompletion, diagnostics, and go-to-definition for Thrift files. It is marked as optional.

```lua
opts = {
  servers = {
    thriftls = {},
  },
}
```

```lua
{
  "nvim-lspconfig",
  optional = true,
  opts = {
    servers = {
      thriftls = {},
    },
  },
}
```

--------------------------------

### Import LazyVim Plugin Extras (TypeScript)

Source: <https://www.lazyvim.org/configuration/examples>

This snippet demonstrates how to import pre-configured plugin specifications from LazyVim's extras. Specifically, it imports the TypeScript language support, which includes LSP, treesitter, mason, and typescript.nvim configurations.

```lua
-- for typescript, LazyVim also includes extra specs to properly setup lspconfig, 
-- treesitter, mason and typescript.nvim. So instead of the above, you can use:
{ import = "lazyvim.plugins.extras.lang.typescript" }
```

--------------------------------

### Configure neotest with RSpec Adapter

Source: <https://www.lazyvim.org/extras/lang/ruby>

Sets up the Neotest framework with the RSpec adapter for running Ruby tests.

```lua
opts = {
  adapters = {
    ["neotest-rspec"] = {
    },
  },
}

{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "olimorris/neotest-rspec",
  },
  opts = {
    adapters = {
      ["neotest-rspec"] = {
      },
    },
  },
}
```

--------------------------------

### Configure chezmoi.nvim plugin

Source: <https://www.lazyvim.org/extras/util/chezmoi>

Configures the xvzc/chezmoi.nvim plugin for managing dotfiles. It includes settings for editing, notifications, telescope integration, and an autocommand for automatic file watching.

```lua
opts = {
  edit = {
    watch = false,
    force = false,
  },
  notification = {
    on_open = true,
    on_apply = true,
    on_watch = false,
  },
  telescope = {
    select = { "<CR>" },
  },
}
```

```lua
{
  "xvzc/chezmoi.nvim",
  cmd = { "ChezmoiEdit" },
  keys = {
    {
      "<leader>sz",
      pick_chezmoi,
      desc = "Chezmoi",
    },
  },
  opts = {
    edit = {
      watch = false,
      force = false,
    },
    notification = {
      on_open = true,
      on_apply = true,
      on_watch = false,
    },
    telescope = {
      select = { "<CR>" },
    },
  },
  init = function()
    vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
      pattern = { vim.env.HOME .. "/.local/share/chezmoi/*" },
      callback = function()
        vim.schedule(require("chezmoi.commands.__edit").watch)
      end,
    })
  end,
}
```

--------------------------------

### Configure telescope-terraform-doc.nvim for Terraform documentation

Source: <https://www.lazyvim.org/extras/lang/terraform>

This snippet configures the telescope-terraform-doc.nvim plugin, which provides Telescope integration for Terraform documentation. It loads the 'terraform_doc' extension for Telescope when it's available.

```lua
opts = {}
```

```lua
{
  "ANGkeith/telescope-terraform-doc.nvim",
  ft = { "terraform", "hcl" },
  config = function()
    LazyVim.on_load("telescope.nvim", function() 
      require("telescope").load_extension("terraform_doc") 
    end)
  end,
}
```

--------------------------------

### Configure nvim-lspconfig servers

Source: <https://www.lazyvim.org/extras/util/dot>

Defines the LSP server configuration for nvim-lspconfig. It demonstrates how to specify servers like bashls within the opts table.

```lua
opts = {  
  servers = {  
    bashls = {},  
  },  
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      bashls = {},
    },
  },
}
```

--------------------------------

### Configure bufferline.nvim Options

Source: <https://www.lazyvim.org/plugins/ui>

Defines the options table for bufferline.nvim, setting up buffer deletion commands, diagnostic integration with LSP, and UI offsets for specific filetypes.

```lua
opts = {  
  options = {  
    -- stylua: ignore  
    close_command = function(n) Snacks.bufdelete(n) end,  
    -- stylua: ignore  
    right_mouse_command = function(n) Snacks.bufdelete(n) end,  
    diagnostics = "nvim_lsp",  
    always_show_bufferline = false,  
    diagnostics_indicator = function(_, _, diag)  
      local icons = LazyVim.config.icons.diagnostics  
      local ret = (diag.error and icons.Error .. diag.error .. " " or "")  
        .. (diag.warning and icons.Warn .. diag.warning or "")  
      return vim.trim(ret)  
    end,  
    offsets = {  
      {  
        filetype = "neo-tree",  
        text = "Neo-tree",  
        highlight = "Directory",  
        text_align = "left",  
      },  
      {  
        filetype = "snacks_layout_box",  
      },  
    },  
    ---@param opts bufferline.IconFetcherOpts  
    get_element_icon = function(opts)  
      return LazyVim.config.icons.ft[opts.filetype]  
    end,  
  },  
}
```

--------------------------------

### Configure telescope_hoogle for Hoogle Integration

Source: <https://www.lazyvim.org/extras/lang/haskell>

Integrates the Hoogle search engine with Telescope for quick lookups of Haskell functions and types directly within Neovim. This configuration loads the 'ht' extension for Telescope.

```lua
opts = function()
  LazyVim.on_load("telescope.nvim", function()
    require("telescope").load_extension("ht")
  end)
end
```

```lua
{
  "luc-tielen/telescope_hoogle",
  ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  opts = function()
    LazyVim.on_load("telescope.nvim", function()
      require("telescope").load_extension("ht")
    end)
  end,
  keys = {
    {
      "<localleader>H",
      "<cmd>Telescope hoogle<cr>",
      ft = "haskell",
      desc = "Hoogle",
    },
  },
}
```

--------------------------------

### Configure Erlang LSP with nvim-lspconfig

Source: <https://www.lazyvim.org/extras/lang/erlang>

Configures the erlangls language server for Neovim. This snippet demonstrates both the options table format and the full plugin specification for lazy.nvim.

```lua
opts = { servers = { erlangls = {}, }, }
```

```lua
{ "neovim/nvim-lspconfig", opts = { servers = { erlangls = {}, }, }, }
```

--------------------------------

### Configure nui.nvim Plugin in LazyVim

Source: <https://www.lazyvim.org/extras/ai/avante>

This snippet shows the basic configuration for the nui.nvim plugin, which is likely a dependency or helper for other UI-related plugins. It's configured to be lazy-loaded.

```lua
opts = nil
```

```lua
{ "MunifTanjim/nui.nvim", lazy = true }
```

--------------------------------

### Integrate Flash.nvim with Telescope

Source: <https://www.lazyvim.org/extras/editor/telescope>

This configuration adds Flash.nvim integration to Telescope, allowing users to jump to search results using the 's' key. It checks for the existence of Flash.nvim before extending Telescope's default mappings.

```lua
{
  "nvim-telescope/telescope.nvim",
  optional = true,
  opts = function(_, opts)
    if not LazyVim.has("flash.nvim") then
      return
    end
    local function flash(prompt_bufnr)
      require("flash").jump({
        pattern = "^",
        label = { after = { 0, 0 } },
        search = {
          mode = "search",
          exclude = {
            function(win)
              return vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "TelescopeResults"
            end,
          },
        },
        action = function(match)
          local picker = require("telescope.actions.state").get_current_picker(prompt_bufnr)
          picker:set_selection(match.pos[1] - 1)
        end,
      })
    end
    opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
      mappings = { n = { s = flash }, i = { ["<c-s>"] = flash } },
    })
  end,
}
```

--------------------------------

### Configure snacks.nvim Plugin with Keybindings

Source: <https://www.lazyvim.org/plugins/util>

Configures the snacks.nvim plugin, enabling bigfile and quickfile options, and defining terminal keybindings. It also sets up custom keybindings for toggling, selecting, and profiling scratch buffers.

```lua
{
  "snacks.nvim",
  opts = {
    bigfile = { enabled = true },
    quickfile = { enabled = true },
    terminal = {
      win = {
        keys = {
          nav_h = { "<C-h>", term_nav("h"), desc = "Go to Left Window", expr = true, mode = "t" },
          nav_j = { "<C-j>", term_nav("j"), desc = "Go to Lower Window", expr = true, mode = "t" },
          nav_k = { "<C-k>", term_nav("k"), desc = "Go to Upper Window", expr = true, mode = "t" },
          nav_l = { "<C-l>", term_nav("l"), desc = "Go to Right Window", expr = true, mode = "t" },
          hide_slash = { "<C-/>", "hide", desc = "Hide Terminal", mode = "t" },
          hide_underscore = { "<c-_>", "hide", desc = "which_key_ignore", mode = "t" },
        },
      },
    },
  },
  -- stylua: ignore
  keys = {
    { "<leader>.",  function() Snacks.scratch() end, desc = "Toggle Scratch Buffer" },
    { "<leader>S",  function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
    { "<leader>dps", function() Snacks.profiler.scratch() end, desc = "Profiler Scratch Buffer" },
  },
}
```

--------------------------------

### Configure blink.cmp icons

Source: <https://www.lazyvim.org/extras/coding/blink>

Extends the blink.cmp appearance configuration to include custom LazyVim icons.

```lua
opts = function(_, opts)
  opts.appearance = opts.appearance or {}
  opts.appearance.kind_icons = vim.tbl_extend("force", opts.appearance.kind_icons or {}, LazyVim.config.icons.kinds)
end
```

```lua
{
  "saghen/blink.cmp",
  opts = function(_, opts)
    opts.appearance = opts.appearance or {}
    opts.appearance.kind_icons = vim.tbl_extend("force", opts.appearance.kind_icons or {}, LazyVim.config.icons.kinds)
  end,
}
```

--------------------------------

### Configure blink.cmp for Avante.nvim Integration in LazyVim

Source: <https://www.lazyvim.org/extras/ai/avante>

This snippet configures blink.cmp to use Avante.nvim as a completion source. It specifies the default source and maps the 'avante' provider to the blink-cmp-avante module.

```lua
opts = {
  sources = {
    default = { "avante" },
    providers = { avante = { module = "blink-cmp-avante", name = "Avante" } },
  },
}
```

```lua
{
  "saghen/blink.cmp",
  optional = true,
  specs = { "Kaiser-Yang/blink-cmp-avante" },
  opts = {
    sources = {
      default = { "avante" },
      providers = { avante = { module = "blink-cmp-avante", name = "Avante" } },
    },
  },
}
```

--------------------------------

### Configure PHP LSP Server in LazyVim

Source: <https://www.lazyvim.org/extras/lang/php>

Set the preferred LSP server for PHP development. Options include 'intelephense' or 'phpactor'. This setting is global and affects how PHP code is analyzed.

```lua
vim.g.lazyvim_php_lsp = "intelephense"
```

--------------------------------

### Configure Elixir Language Server with nvim-lspconfig

Source: <https://www.lazyvim.org/extras/lang/elixir>

Sets up keybindings for the Elixir Language Server (elixirls) to manipulate pipes within the code. It defines commands for 'toPipe' and 'fromPipe' actions, utilizing the LazyVim.lsp.execute function.

```lua
opts = {
  servers = {
    elixirls = {
      keys = {
        {
          "<leader>cp",
          function()
            local params = vim.lsp.util.make_position_params()
            LazyVim.lsp.execute({
              title = "toPipe",
              filter = "elixirls",
              command = "manipulatePipes:serverid",
              arguments = { "toPipe", params.textDocument.uri, params.position.line, params.position.character },
            })
          end,
          desc = "To Pipe",
        },
        {
          "<leader>cP",
          function()
            local params = vim.lsp.util.make_position_params()
            LazyVim.lsp.execute({
              title = "fromPipe",
              filter = "elixirls",
              command = "manipulatePipes:serverid",
              arguments = { "fromPipe", params.textDocument.uri, params.position.line, params.position.character },
            })
          end,
          desc = "From Pipe",
        },
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      elixirls = {
        keys = {
          {
            "<leader>cp",
            function()
              local params = vim.lsp.util.make_position_params()
              LazyVim.lsp.execute({
                title = "toPipe",
                filter = "elixirls",
                command = "manipulatePipes:serverid",
                arguments = { "toPipe", params.textDocument.uri, params.position.line, params.position.character },
              })
            end,
            desc = "To Pipe",
          },
          {
            "<leader>cP",
            function()
              local params = vim.lsp.util.make_position_params()
              LazyVim.lsp.execute({
                title = "fromPipe",
                filter = "elixirls",
                command = "manipulatePipes:serverid",
                arguments = { "fromPipe", params.textDocument.uri, params.position.line, params.position.character },
              })
            end,
            desc = "From Pipe",
          },
        },
      },
    },
  },
}
```

--------------------------------

### LazyVim Plugin Configuration for mason.nvim (Lua)

Source: <https://www.lazyvim.org/extras/lsp/none-ls>

Basic configuration for the mason.nvim plugin within LazyVim. This snippet indicates that no specific options are set, relying on the default behavior of mason.nvim.

```Lua
{ "mason.nvim" }

```

--------------------------------

### Configure conform.nvim for Astro formatting

Source: <https://www.lazyvim.org/extras/lang/astro>

Configures conform.nvim to use Prettier for formatting Astro files if the formatting.prettier extra is enabled.

```lua
opts = function(_, opts)
  if LazyVim.has_extra("formatting.prettier") then
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    opts.formatters_by_ft.astro = { "prettier" }
  end
end
```

```lua
{
  "conform.nvim",
  opts = function(_, opts)
    if LazyVim.has_extra("formatting.prettier") then
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.astro = { "prettier" }
    end
  end,
}
```

--------------------------------

### Configure LSP with Native Neovim API

Source: <https://www.lazyvim.org/news>

This snippet demonstrates configuring the Language Server Protocol (LSP) using Neovim's native `vim.lsp.config` function. This is part of the migration to newer Neovim versions and removes compatibility code for older versions.

```lua
-- Example of configuring LSP with native vim.lsp.config
-- Specific configuration details would follow here.
```

--------------------------------

### Configure nvim-lspconfig for Ember

Source: <https://www.lazyvim.org/extras/lang/ember>

Initializes the Ember language server via lspconfig. This enables LSP features like autocompletion, diagnostics, and go-to-definition for Ember applications.

```lua
opts = { servers = { ember = {}, }, }
```

```lua
{ "neovim/nvim-lspconfig", opts = { servers = { ember = {}, }, }, }
```

--------------------------------

### Configure none-ls.nvim for hadolint

Source: <https://www.lazyvim.org/extras/lang/docker>

Integrates hadolint as a diagnostic source within none-ls.nvim. This allows for real-time linting of Dockerfiles using the null-ls framework.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.diagnostics.hadolint,
  })
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.diagnostics.hadolint,
    })
  end,
}
```

--------------------------------

### Integrate telescope.nvim with aerial.nvim (Optional)

Source: <https://www.lazyvim.org/extras/editor/aerial>

This optional configuration integrates aerial.nvim with telescope.nvim. It loads the 'aerial' extension for Telescope, allowing users to search for symbols using Telescope's interface. A keybinding is provided for easy access.

```lua
opts = function()  
  LazyVim.on_load("telescope.nvim", function()  
    require("telescope").load_extension("aerial")  
  end)  
end  
```

```lua
{  
  "nvim-telescope/telescope.nvim",  
  optional = true,  
  opts = function()  
    LazyVim.on_load("telescope.nvim", function()  
      require("telescope").load_extension("aerial")  
    end)  
  end,  
  keys = {  
    {  
      "<leader>ss",  
      "<cmd>Telescope aerial<cr>",  
      desc = "Goto Symbol (Aerial)",  
    },  
  },  
}  
```

--------------------------------

### blink.compat Plugin Configuration

Source: <https://www.lazyvim.org/extras/ai/tabnine>

Configuration for the blink.compat plugin, which is often used in conjunction with completion engines. This snippet shows how to set up its options, though it doesn't directly involve Tabnine in this specific code block.

```lua
opts = nil
```

```lua
"saghen/blink.compat"
```

--------------------------------

### Configure nvim-dap-python for Debugging

Source: <https://www.lazyvim.org/extras/lang/python>

Sets up the nvim-dap-python plugin for debugging Python code. It configures keybindings for debugging methods and classes, and sets up the 'debugpy-adapter'.

```lua
{
  "mfussenegger/nvim-dap-python",
  -- stylua: ignore
  keys = {
    { "<leader>dPt", function() require('dap-python').test_method() end, desc = "Debug Method", ft = "python" },
    { "<leader>dPc", function() require('dap-python').test_class() end, desc = "Debug Class", ft = "python" },
  },
  config = function()
    require("dap-python").setup("debugpy-adapter")
  end,
}
```

--------------------------------

### Configure conform.nvim for Angular Formatting

Source: <https://www.lazyvim.org/extras/lang/angular>

Configures the conform.nvim plugin to use Prettier for formatting Angular HTML files if the prettier extra is enabled.

```lua
opts = function(_, opts)  
  if LazyVim.has_extra("formatting.prettier") then  
    opts.formatters_by_ft = opts.formatters_by_ft or {}  
    opts.formatters_by_ft.htmlangular = { "prettier" }  
  end  
end
```

```lua
{  
  "conform.nvim",  
  opts = function(_, opts)  
    if LazyVim.has_extra("formatting.prettier") then  
      opts.formatters_by_ft = opts.formatters_by_ft or {}  
      opts.formatters_by_ft.htmlangular = { "prettier" }  
    end  
  end,  
}
```

--------------------------------

### Configure edgy.nvim for Database Integration

Source: <https://www.lazyvim.org/extras/lang/sql>

This snippet configures the edgy.nvim plugin to add database-related panels. It defines options for a 'Database' panel in the right sidebar and a 'DB Query Result' panel in the bottom, utilizing 'dbui' and 'dbout' file types respectively. This integration requires the edgy.nvim plugin.

```lua
opts = function(_, opts) 
  opts.right = opts.right or {} 
  table.insert(opts.right, { 
    title = "Database", 
    ft = "dbui", 
    pinned = true, 
    width = 0.3, 
    open = function() 
      vim.cmd("DBUI") 
    end, 
  })
  
  opts.bottom = opts.bottom or {} 
  table.insert(opts.bottom, { 
    title = "DB Query Result", 
    ft = "dbout", 
  })
end
```

```lua
{
  "folke/edgy.nvim",
  optional = true,
  opts = function(_, opts) 
    opts.right = opts.right or {} 
    table.insert(opts.right, { 
      title = "Database", 
      ft = "dbui", 
      pinned = true, 
      width = 0.3, 
      open = function() 
        vim.cmd("DBUI") 
      end, 
    })
  
    opts.bottom = opts.bottom or {} 
    table.insert(opts.bottom, { 
      title = "DB Query Result", 
      ft = "dbout", 
    })
  end,
}
```

--------------------------------

### Integrate edgy.nvim with aerial.nvim (Optional)

Source: <https://www.lazyvim.org/extras/editor/aerial>

This optional configuration integrates aerial.nvim with edgy.nvim, adding an 'Aerial' tab to the right side panel of edgy. It includes a check to ensure edgy.nvim is loaded before aerial.nvim for proper functionality and defines the panel's title, filetype, and open command.

```lua
opts = function(_, opts)  
  local edgy_idx = LazyVim.plugin.extra_idx("ui.edgy")  
  local aerial_idx = LazyVim.plugin.extra_idx("editor.aerial")  
  
  if edgy_idx and edgy_idx > aerial_idx then  
    LazyVim.warn("The `edgy.nvim` extra must be **imported** before the `aerial.nvim` extra to work properly.", {  
      title = "LazyVim",  
    })  
  end  
  
  opts.right = opts.right or {}  
  table.insert(opts.right, {  
    title = "Aerial",  
    ft = "aerial",  
    pinned = true,  
    open = "AerialOpen",  
  })  
end  
```

```lua
{  
  "folke/edgy.nvim",  
  optional = true,  
  opts = function(_, opts)  
    local edgy_idx = LazyVim.plugin.extra_idx("ui.edgy")  
    local aerial_idx = LazyVim.plugin.extra_idx("editor.aerial")  
  
    if edgy_idx and edgy_idx > aerial_idx then  
      LazyVim.warn("The `edgy.nvim` extra must be **imported** before the `aerial.nvim` extra to work properly.", {  
        title = "LazyVim",  
      })  
    end  
  
    opts.right = opts.right or {}  
    table.insert(opts.right, {  
      title = "Aerial",  
      ft = "aerial",  
      pinned = true,  
      open = "AerialOpen",  
    })  
  end,  
}  
```

--------------------------------

### Configure telescope.nvim with edgy Integration (Lua)

Source: <https://www.lazyvim.org/extras/ui/edgy>

This Lua code snippet configures the telescope.nvim plugin to use edgy's selection window. It sets a default option for `get_selection_window` to navigate to the main window using `require("edgy").goto_main()`.

```Lua
opts = {
  defaults = {
    get_selection_window = function()
      require("edgy").goto_main()
      return 0
    end,
  },
}
```

```Lua
{
  "nvim-telescope/telescope.nvim",
  optional = true,
  opts = {
    defaults = {
      get_selection_window = function()
        require("edgy").goto_main()
        return 0
      end,
    },
  },
}
```

--------------------------------

### Configure Elixir Diagnostics with none-ls.nvim

Source: <https://www.lazyvim.org/extras/lang/elixir>

Sets up the none-ls.nvim plugin to provide diagnostics for Elixir projects using Credo. It configures the 'credo' built-in source and includes a condition to only enable it if a '.credo.exs' file exists in the project root. This is an optional configuration.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.diagnostics.credo.with({
      condition = function(utils)
        return utils.root_has_file(".credo.exs")
      end,
    }),
  })
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.diagnostics.credo.with({
        condition = function(utils)
          return utils.root_has_file(".credo.exs")
        end,
      }),
    })
  end,
}
```

--------------------------------

### Configure Zig LSP (ZLS)

Source: <https://www.lazyvim.org/extras/lang/zig>

Configures nvim-lspconfig to enable the Zig Language Server (ZLS). This provides IDE-like features such as autocompletion and diagnostics.

```lua
opts = {
  servers = {
    zls = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      zls = {},
    },
  },
}
```

--------------------------------

### Configure flash.nvim for Enhanced Navigation

Source: <https://www.lazyvim.org/plugins/editor>

This snippet sets up flash.nvim to improve search and navigation by adding labels to matches. It defines keybindings for jumping, treesitter integration, and remote operations.

```lua
opts = {}
```

```lua
{
  "folke/flash.nvim",
  event = "VeryLazy",
  vscode = true,
  ---@type Flash.Config
  opts = {},
  keys = {
    { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
    { "S", mode = { "n", "o", "x" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
    { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
    { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    { "<c-space>", mode = { "n", "o", "x" },
      function() 
        require("flash").treesitter({
          actions = {
            ["<c-space>"] = "next",
            ["<BS>"] = "prev"
          }
        }) 
      end, desc = "Treesitter Incremental Selection" },
  },
}
```

--------------------------------

### Configure haskell-snippets.nvim for Code Snippets

Source: <https://www.lazyvim.org/extras/lang/haskell>

Sets up haskell-snippets.nvim, which provides a collection of useful code snippets for Haskell development. It integrates with LuaSnip for snippet expansion.

```lua
opts = {}
```

```lua
{
  "mrcjkb/haskell-snippets.nvim",
  dependencies = { "L3MON4D3/LuaSnip" },
  ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  config = function()
    local haskell_snippets = require("haskell-snippets").all
    require("luasnip").add_snippets("haskell", haskell_snippets, { key = "haskell" })
  end,
}
```

--------------------------------

### LazyVim Plugin Configuration for none-ls.nvim (Lua)

Source: <https://www.lazyvim.org/extras/lsp/none-ls>

Sets up the none-ls.nvim plugin within LazyVim, including its dependencies and initialization logic. It registers a custom formatter with LazyVim's formatting system and defines available sources based on the buffer's filetype.

```Lua
{
  "nvimtools/none-ls.nvim",
  event = "LazyFile",
  dependencies = { "mason.nvim" },
  init = function()
    LazyVim.on_very_lazy(function()
      -- register the formatter with LazyVim
      LazyVim.format.register({
        name = "none-ls.nvim",
        priority = 200, -- set higher than conform, the builtin formatter
        primary = true,
        format = function(buf)
          return LazyVim.lsp.format({
            bufnr = buf,
            filter = function(client)
              return client.name == "null-ls"
            end,
          })
        end,
        sources = function(buf)
          local ret = require("null-ls.sources").get_available(vim.bo[buf].filetype, "NULL_LS_FORMATTING") or {}
          return vim.tbl_map(function(source)
            return source.name
          end, ret)
        end,
      })
    end)
  end,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.root_dir = opts.root_dir
      or require("null-ls.utils").root_pattern(".null-ls-root", ".neoconf.json", "Makefile", ".git")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.formatting.fish_indent,
      nls.builtins.diagnostics.fish,
      nls.builtins.formatting.stylua,
      nls.builtins.formatting.shfmt,
    })
  end,
}

```

--------------------------------

### Configure nvim-lspconfig for Helm

Source: <https://www.lazyvim.org/extras/lang/helm>

Sets up the Helm language server (helm_ls) within nvim-lspconfig to provide IDE-like features such as diagnostics and completion for Helm templates.

```lua
opts = { servers = { helm_ls = {} } }
{ "neovim/lspconfig", opts = { servers = { helm_ls = {} } } }
```

--------------------------------

### Configure Biome with conform.nvim

Source: <https://www.lazyvim.org/extras/lang/typescript/biome>

Integrates Biome as a formatter for conform.nvim. It dynamically updates the formatters_by_ft table and defines the biome-check formatter settings.

```lua
opts = function(_, opts)
  opts.formatters_by_ft = opts.formatters_by_ft or {}
  for _, ft in ipairs(supported) do
    opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
    table.insert(opts.formatters_by_ft[ft], "biome-check")
  end
  
  opts.formatters = opts.formatters or {}
  opts.formatters["biome-check"] = {
    require_cwd = true,
  }
end
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  ---@param opts conform.setupOpts
  opts = function(_, opts)
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    for _, ft in ipairs(supported) do
      opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
      table.insert(opts.formatters_by_ft[ft], "biome-check")
    end
  
    opts.formatters = opts.formatters or {}
    opts.formatters["biome-check"] = {
      require_cwd = true,
    }
  end,
}
```

--------------------------------

### Configure render-markdown.nvim

Source: <https://www.lazyvim.org/extras/lang/elixir>

Configures the render-markdown plugin to include support for livebook files. This allows markdown rendering features to be applied to additional file types.

```lua
opts = nil
```

```lua
{
  "MeanderingProgrammer/render-markdown.nvim",
  optional = true,
  ft = function(_, ft)
    vim.list_extend(ft, { "livebook" })
  end,
}
```

--------------------------------

### Specify mason.nvim plugin in configuration

Source: <https://www.lazyvim.org/plugins/formatting>

This snippet demonstrates how to specify the 'mason.nvim' plugin within a configuration table, likely for a plugin manager like Lazy.nvim.

```lua
{ "mason.nvim" }
```

--------------------------------

### Configure Elm formatting with conform.nvim

Source: <https://www.lazyvim.org/extras/lang/elm>

Sets up conform.nvim to use elm-format for formatting Elm source files. This is an optional plugin configuration.

```lua
opts = {
  formatters_by_ft = {
    elm = { "elm_format" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      elm = { "elm_format" },
    },
  },
}
```

--------------------------------

### Configure Dart Language Server (nvim-lspconfig)

Source: <https://www.lazyvim.org/extras/lang/dart>

Sets up the Dart language server for nvim-lspconfig. This provides features like autocompletion, go-to-definition, and diagnostics for Dart projects. It requires the 'dartls' server to be available.

```lua
opts = {
  servers = {
    dartls = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      dartls = {},
    },
  },
}
```

--------------------------------

### Configure Elixir Syntax Highlighting with nvim-treesitter

Source: <https://www.lazyvim.org/extras/lang/elixir>

Ensures that Elixir, Heex, and Eex syntax are correctly highlighted by nvim-treesitter. It also registers 'livebook' as a markdown language for potential future use.

```lua
opts = function(_, opts)
  opts.ensure_installed = opts.ensure_installed or {}
  vim.list_extend(opts.ensure_installed, { "elixir", "heex", "eex" })
  vim.treesitter.language.register("markdown", "livebook")
end
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    opts.ensure_installed = opts.ensure_installed or {}
    vim.list_extend(opts.ensure_installed, { "elixir", "heex", "eex" })
    vim.treesitter.language.register("markdown", "livebook")
  end,
}
```

--------------------------------

### Configure nvim-cmp with Conjure Source

Source: <https://www.lazyvim.org/extras/lang/clojure>

This snippet shows how to optionally extend nvim-cmp's completion sources to include 'conjure', enabling Clojure-specific completions alongside other sources.

```lua
opts = function(_, opts)
  if type(opts.sources) == "table" then
    vim.list_extend(opts.sources, { name = "conjure" })
  end
end
```

```lua
{
  "hrsh7th/nvim-cmp",
  optional = true,
  dependencies = {
    "PaterJason/cmp-conjure",
  },
  opts = function(_, opts)
    if type(opts.sources) == "table" then
      vim.list_extend(opts.sources, { name = "conjure" })
    end
  end,
}
```

--------------------------------

### Configure nvim-dap with Ruby Support

Source: <https://www.lazyvim.org/extras/lang/ruby>

Optional configuration for nvim-dap that includes Ruby debugger dependencies.

```lua
opts = nil

{
  "mfussenegger/nvim-dap",
  optional = true,
  dependencies = {
    "suketa/nvim-dap-ruby",
    config = function()
      require("dap-ruby").setup()
    end,
  },
}
```

--------------------------------

### Configure mini.hipatterns options

Source: <https://www.lazyvim.org/extras/util/mini-hipatterns>

Defines the options for mini.hipatterns, including custom highlighters for hex colors and shorthand color patterns.

```lua
opts = function()  
  local hi = require("mini.hipatterns")  
  return {  
    tailwind = {  
      enabled = true,  
      ft = {  
        "astro",  
        "css",  
        "heex",  
        "html",  
        "html-eex",  
        "javascript",  
        "javascriptreact",  
        "rust",  
        "svelte",  
        "typescript",  
        "typescriptreact",  
        "vue",  
      },  
      style = "full",  
    },  
    highlighters = {  
      hex_color = hi.gen_highlighter.hex_color({ priority = 2000 }),  
      shorthand = {  
        pattern = "()#%x%x%x()%f[^%x%w]",  
        group = function(_, _, data)  
          ---@type string  
          local match = data.full_match  
          local r, g, b = match:sub(2, 2), match:sub(3, 3), match:sub(4, 4)  
          local hex_color = "#" .. r .. r .. g .. g .. b .. b  
  
          return MiniHipatterns.compute_hex_color_group(hex_color, "bg")  
        end,  
        extmark_opts = { priority = 2000 },  
      },  
    },  
  }  
end
```

--------------------------------

### Configure Avante.nvim with Copilot Provider in LazyVim

Source: <https://www.lazyvim.org/extras/ai/avante>

This snippet configures the core avante.nvim plugin, setting the provider to 'copilot' and disabling automatic keymap setting. It also defines various commands and keybindings for interacting with Avante.nvim.

```lua
opts = {
  provider = "copilot",
  selection = {
    hint_display = "none",
  },
  behaviour = {
    auto_set_keymaps = false,
  },
}
```

```lua
{
  "yetone/avante.nvim",
  build = vim.fn.has("win32") ~= 0 and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
    or "make",
  event = "VeryLazy",
  opts = {
    provider = "copilot",
    selection = {
      hint_display = "none",
    },
    behaviour = {
      auto_set_keymaps = false,
    },
  },
  cmd = {
    "AvanteAsk",
    "AvanteBuild",
    "AvanteChat",
    "AvanteClear",
    "AvanteEdit",
    "AvanteFocus",
    "AvanteHistory",
    "AvanteModels",
    "AvanteRefresh",
    "AvanteShowRepoMap",
    "AvanteStop",
    "AvanteSwitchProvider",
    "AvanteToggle",
  },
  keys = {
    { "<leader>aa", "<cmd>AvanteAsk<CR>", desc = "Ask Avante" },
    { "<leader>ac", "<cmd>AvanteChat<CR>", desc = "Chat with Avante" },
    { "<leader>ae", "<cmd>AvanteEdit<CR>", desc = "Edit Avante" },
    { "<leader>af", "<cmd>AvanteFocus<CR>", desc = "Focus Avante" },
    { "<leader>ah", "<cmd>AvanteHistory<CR>", desc = "Avante History" },
    { "<leader>am", "<cmd>AvanteModels<CR>", desc = "Select Avante Model" },
    { "<leader>an", "<cmd>AvanteChatNew<CR>", desc = "New Avante Chat" },
    { "<leader>ap", "<cmd>AvanteSwitchProvider<CR>", desc = "Switch Avante Provider" },
    { "<leader>ar", "<cmd>AvanteRefresh<CR>", desc = "Refresh Avante" },
    { "<leader>as", "<cmd>AvanteStop<CR>", desc = "Stop Avante" },
    { "<leader>at", "<cmd>AvanteToggle<CR>", desc = "Toggle Avante" },
  },
}
```

--------------------------------

### Enable SchemaStore.nvim for YAML Schema Support

Source: <https://www.lazyvim.org/extras/lang/json>

This configuration enables the SchemaStore.nvim plugin, which provides schema support for various file types, including YAML. The 'lazy = true' option ensures it's loaded on demand. 'version = false' is used because the last release is outdated.

```lua
opts = nil
```

```lua
{
  "b0o/SchemaStore.nvim",
  lazy = true,
  version = false, -- last release is way too old
}
```

--------------------------------

### Configure nvim-dap for .NET debugging

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Configures the nvim-dap adapter for netcoredbg to support C#, F#, and VB. It dynamically sets the executable path and prompts the user for the DLL file path during launch.

```lua
opts = function()  
  local dap = require("dap")  
  if not dap.adapters["netcoredbg"] then  
    require("dap").adapters["netcoredbg"] = {  
      type = "executable",  
      command = vim.fn.exepath("netcoredbg"),  
      args = { "--interpreter=vscode" },  
      options = {  
        detached = false,  
      },  
    }  
  end  
  for _, lang in ipairs({ "cs", "fsharp", "vb" }) do  
    if not dap.configurations[lang] then  
      dap.configurations[lang] = {  
        {  
          type = "netcoredbg",  
          name = "Launch file",  
          request = "launch",  
          ---@diagnostic disable-next-line: redundant-parameter  
          program = function()  
            return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/", "file")  
          end,  
          cwd = "${workspaceFolder}",  
        },  
      }  
    end  
  end  
end
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  opts = function()  
    local dap = require("dap")  
    if not dap.adapters["netcoredbg"] then  
      require("dap").adapters["netcoredbg"] = {  
        type = "executable",  
        command = vim.fn.exepath("netcoredbg"),  
        args = { "--interpreter=vscode" },  
        options = {  
          detached = false,  
        },  
      }  
    end  
    for _, lang in ipairs({ "cs", "fsharp", "vb" }) do  
      if not dap.configurations[lang] then  
        dap.configurations[lang] = {  
          {  
            type = "netcoredbg",  
            name = "Launch file",  
            request = "launch",  
            ---@diagnostic disable-next-line: redundant-parameter  
            program = function()  
              return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/", "file")  
            end,  
            cwd = "${workspaceFolder}",  
          },  
        }  
      end  
    end  
  end,
}
```

--------------------------------

### Configure telescope.nvim with Terraform extensions

Source: <https://www.lazyvim.org/extras/lang/terraform>

This configuration sets up the optional telescope.nvim plugin and includes two Terraform-specific extensions: telescope-terraform-doc.nvim and telescope-terraform.nvim. These extensions enhance Telescope's capabilities for searching and interacting with Terraform code and documentation.

```lua
opts = nil
```

```lua
{
  "nvim-telescope/telescope.nvim",
  optional = true,
  specs = {
    {
      "ANGkeith/telescope-terraform-doc.nvim",
      ft = { "terraform", "hcl" },
      config = function()
        LazyVim.on_load("telescope.nvim", function() 
          require("telescope").load_extension("terraform_doc") 
        end)
      end,
    },
    {
      "cappyzawa/telescope-terraform.nvim",
      ft = { "terraform", "hcl" },
      config = function()
        LazyVim.on_load("telescope.nvim", function() 
          require("telescope").load_extension("terraform") 
        end)
      end,
    },
  },
}
```

--------------------------------

### Configure nvim-treesitter for Rust

Source: <https://www.lazyvim.org/extras/lang/rust>

Adds Rust and RON support to nvim-treesitter. The first snippet shows the options table, and the second shows the full plugin specification.

```lua
opts = { ensure_installed = { "rust", "ron" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "rust", "ron" } },
}
```

--------------------------------

### Configure blink.cmp with lazydev

Source: <https://www.lazyvim.org/extras/coding/blink>

Integrates lazydev as a completion source for Lua files with higher priority than LSP.

```lua
opts = {
  sources = {
    per_filetype = {
      lua = { inherit_defaults = true, "lazydev" },
    },
    providers = {
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        score_offset = 100,
      },
    },
  },
}
```

```lua
{
  "saghen/blink.cmp",
  opts = {
    sources = {
      per_filetype = {
        lua = { inherit_defaults = true, "lazydev" },
      },
      providers = {
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          score_offset = 100,
        },
      },
    },
  },
}
```

--------------------------------

### Configure Fzf-Lua Keybindings

Source: <https://www.lazyvim.org/extras/editor/fzf>

Defines key mappings for fzf-lua to enable efficient searching, git integration, and buffer management. It uses LazyVim's picker utility to handle root directory and current working directory contexts.

```lua
keys = {
  { "<leader>,", "<cmd>FzfLua buffers sort_mru=true sort_lastused=true<cr>", desc = "Switch Buffer" },
  { "<leader>/", LazyVim.pick("live_grep"), desc = "Grep (Root Dir)" },
  { "<leader>ff", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
  { "<leader>gs", "<cmd>FzfLua git_status<CR>", desc = "Status" },
  { "<leader>ss", function() require("fzf-lua").lsp_document_symbols({ regex_filter = symbols_filter }) end, desc = "Goto Symbol" }
}
```

--------------------------------

### Configure Typst LSP with Tinymist

Source: <https://www.lazyvim.org/extras/lang/typst>

Configures the tinymist LSP server for Typst, including custom keybindings to pin the main file and setting the formatter to typstyle.

```lua
opts = { servers = { tinymist = { keys = { { "<leader>cP", function() local buf_name = vim.api.nvim_buf_get_name(0) local file_name = vim.fn.fnamemodify(buf_name, ":t") LazyVim.lsp.execute({ title = "Pin Main", filter = "tinymist", command = "tinymist.pinMain", arguments = { buf_name }, }) LazyVim.info("Tinymist: Pinned " .. file_name) end, desc = "Pin main file", }, }, single_file_support = true, settings = { formatterMode = "typstyle", }, }, }, }
```

```lua
{ "neovim/nvim-lspconfig", opts = { servers = { tinymist = { keys = { { "<leader>cP", function() local buf_name = vim.api.nvim_buf_get_name(0) local file_name = vim.fn.fnamemodify(buf_name, ":t") LazyVim.lsp.execute({ title = "Pin Main", filter = "tinymist", command = "tinymist.pinMain", arguments = { buf_name }, }) LazyVim.info("Tinymist: Pinned " .. file_name) end, desc = "Pin main file", }, }, single_file_support = true, settings = { formatterMode = "typstyle", }, }, }, }, }
```

--------------------------------

### Configure neotest-pest and neotest-phpunit

Source: <https://www.lazyvim.org/extras/lang/php>

Sets up testing adapters for Pest and PHPUnit within neotest. This allows running PHP tests directly from Neovim.

```lua
opts = nil
```

```lua
{
  "V13Axel/neotest-pest",
  "olimorris/neotest-phpunit",
}
```

```lua
"olimorris/neotest-phpunit"
```

```lua
{
  "neotest-pest",
  ["neotest-phpunit"] = {
    root_ignore_files = { "tests/Pest.php" },
  },
}
```

--------------------------------

### Configure mini.icons for Chezmoi

Source: <https://www.lazyvim.org/extras/util/chezmoi>

Defines custom file icons for Chezmoi-specific files and templates within the mini.icons plugin.

```lua
opts = {
  file = {
    [".chezmoiignore"] = { glyph = "", hl = "MiniIconsGrey" },
    [".chezmoiremove"] = { glyph = "", hl = "MiniIconsGrey" },
    [".chezmoiroot"] = { glyph = "", hl = "MiniIconsGrey" },
    [".chezmoiversion"] = { glyph = "", hl = "MiniIconsGrey" },
    ["bash.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    ["json.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    ["ps1.tmpl"] = { glyph = "󰨊", hl = "MiniIconsGrey" },
    ["sh.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    ["toml.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    ["yaml.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    ["zsh.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
  },
}
```

```lua
{
  "nvim-mini/mini.icons",
  opts = {
    file = {
      [".chezmoiignore"] = { glyph = "", hl = "MiniIconsGrey" },
      [".chezmoiremove"] = { glyph = "", hl = "MiniIconsGrey" },
      [".chezmoiroot"] = { glyph = "", hl = "MiniIconsGrey" },
      [".chezmoiversion"] = { glyph = "", hl = "MiniIconsGrey" },
      ["bash.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
      ["json.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
      ["ps1.tmpl"] = { glyph = "󰨊", hl = "MiniIconsGrey" },
      ["sh.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
      ["toml.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
      ["yaml.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
      ["zsh.tmpl"] = { glyph = "", hl = "MiniIconsGrey" },
    },
  },
}
```

--------------------------------

### Configure Server-Specific LSP Keymaps in Neovim

Source: <https://www.lazyvim.org/configuration/keymaps>

This snippet illustrates how to set up keymaps for a specific LSP server (e.g., vtsls) within Neovim using the nvim-lspconfig plugin. It allows for custom actions like organizing imports.

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      vtsls = {
        keys = {
          { "<leader>co", function() 
            vim.lsp.buf.code_action({
              apply = true,
              context = { only = { "source.organizeImports" }, diagnostics = {} },
            })
          end, desc = "Organize Imports" },
        },
      },
    },
  },
}
```

--------------------------------

### Configure blink.cmp keymaps and source providers

Source: <https://www.lazyvim.org/extras/coding/blink>

Customizes blink.cmp keymaps for super-tab support and dynamically transforms completion item kinds to match LazyVim icon configurations.

```lua
if not opts.keymap["<Tab>"] then
  if opts.keymap.preset == "super-tab" then
    opts.keymap["<Tab>"] = {
      require("blink.cmp.keymap.presets").get("super-tab")["<Tab>"][1],
      LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
      "fallback",
    }
  else
    opts.keymap["<Tab>"] = {
      LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
      "fallback",
    }
  end
end
opts.sources.compat = nil
for _, provider in pairs(opts.sources.providers or {}) do
  if provider.kind then
    local CompletionItemKind = require("blink.cmp.types").CompletionItemKind
    local kind_idx = #CompletionItemKind + 1
    CompletionItemKind[kind_idx] = provider.kind
    CompletionItemKind[provider.kind] = kind_idx
    local transform_items = provider.transform_items
    provider.transform_items = function(ctx, items)
      items = transform_items and transform_items(ctx, items) or items
      for _, item in ipairs(items) do
        item.kind = kind_idx or item.kind
        item.kind_icon = LazyVim.config.icons.kinds[item.kind_name] or item.kind_icon or nil
      end
      return items
    end
    provider.kind = nil
  end
end
require("blink.cmp").setup(opts)
```

--------------------------------

### Configure neotest-zig Adapter

Source: <https://www.lazyvim.org/extras/lang/zig>

Configures the neotest-zig plugin to enable test runner support for Zig projects within Neovim.

```lua
opts = nil
```

```lua
{
  "lawrence-laz/neotest-zig",
}
```

--------------------------------

### Configure conform.nvim for Svelte formatting

Source: <https://www.lazyvim.org/extras/lang/svelte>

Configures conform.nvim to use Prettier for formatting Svelte files, provided the formatting.prettier extra is enabled.

```lua
opts = function(_, opts)
  if LazyVim.has_extra("formatting.prettier") then
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    opts.formatters_by_ft.svelte = { "prettier" }
  end
end
```

```lua
{
  "conform.nvim",
  opts = function(_, opts)
    if LazyVim.has_extra("formatting.prettier") then
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.svelte = { "prettier" }
    end
  end,
}
```

--------------------------------

### Configure edgy.nvim layout for Overseer

Source: <https://www.lazyvim.org/extras/editor/overseer>

Adds the Overseer task list window to the right panel layout in edgy.nvim.

```lua
opts = function(_, opts)  
  opts.right = opts.right or {}  
  table.insert(opts.right, {  
    title = "Overseer",  
    ft = "OverseerList",  
    open = function()  
      require("overseer").open()  
    end,  
  })  
end  
```

```lua
{  
  "folke/edgy.nvim",  
  optional = true,  
  opts = function(_, opts)  
    opts.right = opts.right or {}  
    table.insert(opts.right, {  
      title = "Overseer",  
      ft = "OverseerList",  
      open = function()  
        require("overseer").open()  
      end,  
    })  
  end,  
}  
```

--------------------------------

### Configure Codeium Plugin Options

Source: <https://www.lazyvim.org/extras/ai/codeium>

Sets up default options for the Codeium plugin, controlling features like completion source enablement and virtual text display. It depends on the `ai_cmp` global variable to determine if the completion source should be enabled. The virtual text can be enabled or disabled based on this variable, and key bindings for navigation are provided.

```lua
opts = {
  enable_cmp_source = vim.g.ai_cmp,
  virtual_text = {
    enabled = not vim.g.ai_cmp,
    key_bindings = {
      accept = false, -- handled by nvim-cmp / blink.cmp
      next = "<M-]>",
      prev = "<M-[>",
    },
  },
}
```

```lua
{
  "Exafunction/codeium.nvim",
  cmd = "Codeium",
  event = "InsertEnter",
  build = ":Codeium Auth",
  opts = {
    enable_cmp_source = vim.g.ai_cmp,
    virtual_text = {
      enabled = not vim.g.ai_cmp,
      key_bindings = {
        accept = false, -- handled by nvim-cmp / blink.cmp
        next = "<M-]>",
        prev = "<M-[>",
      },
    },
  },
}
```

--------------------------------

### Configure nvim-cmp Completion Engine (Lua)

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua code configures the nvim-cmp completion engine for Neovim. It sets up LSP capabilities, defines custom key mappings for navigation and confirmation, specifies completion sources (lazydev, nvim_lsp, path, buffer), and customizes the display format with icons and width adjustments. It also includes experimental support for ghost text.

```lua
opts = function()  
  -- Register nvim-cmp lsp capabilities  
  vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })  
  
  vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment", default = true })  
  local cmp = require("cmp")  
  local defaults = require("cmp.config.default")()  
  local auto_select = true  
  return {  
    auto_brackets = {}, -- configure any filetype to auto add brackets  
    completion = {  
      completeopt = "menu,menuone,noinsert" .. (auto_select and "" or ",noselect"),  
    },
    preselect = auto_select and cmp.PreselectMode.Item or cmp.PreselectMode.None,  
    mapping = cmp.mapping.preset.insert({
      ["<C-b>"] = cmp.mapping.scroll_docs(-4),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
      ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<CR>"] = LazyVim.cmp.confirm({ select = auto_select }),
      ["<C-y>"] = LazyVim.cmp.confirm({ select = true }),
      ["<S-CR>"] = LazyVim.cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.  
      ["<C-CR>"] = function(fallback)  
        cmp.abort()
        fallback()
      end,
      ["<tab>"] = function(fallback)  
        return LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }, fallback)()  
      end,
    }),  
    sources = cmp.config.sources({
      { name = "lazydev" },
      { name = "nvim_lsp" },
      { name = "path" },
    }, {
      { name = "buffer" },
    }),  
    formatting = {
      format = function(entry, item)  
        local icons = LazyVim.config.icons.kinds  
        if icons[item.kind] then  
          item.kind = icons[item.kind] .. item.kind  
        end  

        local widths = {
          abbr = vim.g.cmp_widths and vim.g.cmp_widths.abbr or 40,
          menu = vim.g.cmp_widths and vim.g.cmp_widths.menu or 30,
        }

        for key, width in pairs(widths) do  
          if item[key] and vim.fn.strdisplaywidth(item[key]) > width then  
            item[key] = vim.fn.strcharpart(item[key], 0, width - 1) .. "…"  
          end  
        end  

        return item  
      end,
    },
    experimental = {
      -- only show ghost text when we show ai completions  
      ghost_text = vim.g.ai_cmp and {
        hl_group = "CmpGhostText",
      } or false,
    },
    sorting = defaults.sorting,
  }
end  
```

--------------------------------

### Configure conform.nvim for Ember Formatting

Source: <https://www.lazyvim.org/extras/lang/ember>

Integrates Prettier as a formatter for Glimmer files if the formatting.prettier extra is enabled. It dynamically updates the formatters_by_ft table to include glimmer support.

```lua
opts = function(_, opts)
  if LazyVim.has_extra("formatting.prettier") then
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    opts.formatters_by_ft.glimmer = { "prettier" }
  end
end
```

```lua
{ "conform.nvim", opts = function(_, opts)
  if LazyVim.has_extra("formatting.prettier") then
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    opts.formatters_by_ft.glimmer = { "prettier" }
  end
end, }
```

--------------------------------

### Configure blink.compat dependency

Source: <https://www.lazyvim.org/extras/coding/blink>

Sets up blink.compat as an optional dependency for plugins requiring compatibility layers.

```lua
{
  "saghen/blink.compat",
  optional = true,
  opts = {},
  version = not vim.g.lazyvim_blink_main and "*",
}
```

--------------------------------

### Configure nvim-dap for PHP Debugging

Source: <https://www.lazyvim.org/extras/lang/php>

Sets up the PHP debug adapter for nvim-dap, enabling debugging of PHP applications directly within Neovim. This is an optional configuration.

```lua
opts = function()
  local dap = require("dap")
  dap.adapters.php = {
    type = "executable",
    command = "php-debug-adapter",
    args = {},
  }
end
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  opts = function()
    local dap = require("dap")
    dap.adapters.php = {
      type = "executable",
      command = "php-debug-adapter",
      args = {},
    }
  end,
}
```

--------------------------------

### Configure blink.cmp for LaTeX Symbols Integration

Source: <https://www.lazyvim.org/extras/lang/julia>

This configuration integrates LaTeX symbol completion into blink.cmp, a completion plugin. It specifies 'latex_symbols' as a compatible source and configures its provider settings.

```lua
opts = {
  sources = {
    compat = { "latex_symbols" },
    providers = {
      latex_symbols = {
        kind = "LatexSymbols",
        async = true,
        opts = {
          strategy = 0, -- mixed
        },
      },
    },
  },
}
```

```lua
{
  "saghen/blink.cmp",
  optional = true,
  dependencies = { "kdheepak/cmp-latex-symbols", "saghen/blink.compat" },
  opts = {
    sources = {
      compat = { "latex_symbols" },
      providers = {
        latex_symbols = {
          kind = "LatexSymbols",
          async = true,
          opts = {
            strategy = 0, -- mixed
          },
        },
      },
    },
  },
}
```

--------------------------------

### Configure snacks.nvim Picker Actions

Source: <https://www.lazyvim.org/extras/ai/sidekick>

This snippet adds a custom action to the snacks.nvim picker, allowing users to trigger Sidekick functionality via keybindings in normal or insert mode.

```lua
opts = {
  picker = {
    actions = {
      sidekick_send = function(...)
        return require("sidekick.cli.picker.snacks").send(...)
      end,
    },
    win = {
      input = {
        keys = {
          ["<a-a>"] = {
            "sidekick_send",
            mode = { "n", "i" },
          },
        },
      },
    },
  },
}
```

```lua
{
  "folke/snacks.nvim",
  optional = true,
  opts = {
    picker = {
      actions = {
        sidekick_send = function(...)
          return require("sidekick.cli.picker.snacks").send(...)
        end,
      },
      win = {
        input = {
          keys = {
            ["<a-a>"] = {
              "sidekick_send",
              mode = { "n", "i" },
            },
          },
        },
      },
    },
  },
}
```

--------------------------------

### Configure nvim-lspconfig for Julia Language Server

Source: <https://www.lazyvim.org/extras/lang/julia>

This configuration sets up the julials language server using nvim-lspconfig. It enables features like code completion, linting, and diagnostics by mirroring the default settings of the Julia VS Code extension.

```lua
opts = {
  servers = {
    julials = {
      settings = {
        -- use the same default settings as the Julia VS Code extension
        julia = {
          completionmode = "qualify",
          lint = { missingrefs = "none" },
        },
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      julials = {
        settings = {
          -- use the same default settings as the Julia VS Code extension
          julia = {
            completionmode = "qualify",
            lint = { missingrefs = "none" },
          },
        },
      },
    },
  },
}
```

--------------------------------

### Configure nvim-lint for Nix linting

Source: <https://www.lazyvim.org/extras/lang/nix>

Sets up nvim-lint to provide linting capabilities for Nix files using the 'statix' linter. This is an optional configuration that helps identify and report potential issues in Nix code.

```lua
opts = {
  linters_by_ft = {
    nix = { "statix" },
  },
}
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      nix = { "statix" },
    },
  },
}
```

--------------------------------

### Configure Neo-tree Options

Source: <https://www.lazyvim.org/extras/editor/neo-tree>

Defines the core configuration options for neo-tree, including filesystem behavior, window mappings for file operations, and custom component icons.

```lua
opts = {  
  sources = { "filesystem", "buffers", "git_status" },  
  open_files_do_not_replace_types = { "terminal", "Trouble", "trouble", "qf", "Outline" },  
  filesystem = {  
    bind_to_cwd = false,  
    follow_current_file = { enabled = true },  
    use_libuv_file_watcher = true,  
  },  
  window = {  
    mappings = {  
      ["l"] = "open",  
      ["h"] = "close_node",  
      ["<space>"] = "none",  
      ["Y"] = {  
        function(state)  
          local node = state.tree:get_node()  
          local path = node:get_id()  
          vim.fn.setreg("+", path, "c")  
        end,  
        desc = "Copy Path to Clipboard",  
      },  
      ["O"] = {  
        function(state)  
          require("lazy.util").open(state.tree:get_node().path, { system = true })  
        end,  
        desc = "Open with System Application",  
      },  
      ["P"] = { "toggle_preview", config = { use_float = false } },  
    },  
  },  
  default_component_configs = {  
    indent = {  
      with_expanders = true,  
      expander_collapsed = "",  
      expander_expanded = "",  
      expander_highlight = "NeoTreeExpander",  
    },  
    git_status = {  
      symbols = {  
        unstaged = "󰄱",  
        staged = "󰱒",  
      },  
    },  
  },  
}
```

--------------------------------

### Configure conform.nvim formatters for Haskell and Cabal

Source: <https://www.lazyvim.org/extras/lang/haskell>

This snippet shows how to configure the conform.nvim plugin to use specific formatters for Haskell and Cabal filetypes. It defines a table 'opts' with 'formatters_by_ft' to map filetypes to their respective formatter executables.

```lua
opts = {
  formatters_by_ft = {
    haskell = { "fourmolu" },
    cabal = { "cabal_fmt" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      haskell = { "fourmolu" },
      cabal = { "cabal_fmt" },
    },
  },
}
```

--------------------------------

### Configure Filetype Icons with mini.icons

Source: <https://www.lazyvim.org/extras/lang/typescript>

Defines custom filetype icons for various configuration and lock files using the `mini.icons` plugin. This enhances visual identification of project files in the file explorer or buffers.

```lua
opts = {
  file = {
    [".eslintrc.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
    [".node-version"] = { glyph = "", hl = "MiniIconsGreen" },
    [".prettierrc"] = { glyph = "", hl = "MiniIconsPurple" },
    [".yarnrc.yml"] = { glyph = "", hl = "MiniIconsBlue" },
    ["eslint.config.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
    ["package.json"] = { glyph = "", hl = "MiniIconsGreen" },
    ["tsconfig.json"] = { glyph = "", hl = "MiniIconsAzure" },
    ["tsconfig.build.json"] = { glyph = "", hl = "MiniIconsAzure" },
    ["yarn.lock"] = { glyph = "", hl = "MiniIconsBlue" },
  },
}
```

```lua
{
  "nvim-mini/mini.icons",
  opts = {
    file = {
      [".eslintrc.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
      [".node-version"] = { glyph = "", hl = "MiniIconsGreen" },
      [".prettierrc"] = { glyph = "", hl = "MiniIconsPurple" },
      [".yarnrc.yml"] = { glyph = "", hl = "MiniIconsBlue" },
      ["eslint.config.js"] = { glyph = "󰱺", hl = "MiniIconsYellow" },
      ["package.json"] = { glyph = "", hl = "MiniIconsGreen" },
      ["tsconfig.json"] = { glyph = "", hl = "MiniIconsAzure" },
      ["tsconfig.build.json"] = { glyph = "", hl = "MiniIconsAzure" },
      ["yarn.lock"] = { glyph = "", hl = "MiniIconsBlue" },
    },
  },
}
```

--------------------------------

### Configure Root Directory Detection

Source: <https://www.lazyvim.org/news>

Customize how LazyVim detects the project root directory using a list of detectors, patterns, or custom functions.

```lua
-- LazyVim root dir detection
-- Each entry can be:
-- * the name of a detector function like `lsp` or `cwd`
-- * a pattern or array of patterns like `.git` or `lua`.
-- * a function with signature `function(buf) -> string|string[]`
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

-- To disable root detection set to just "cwd"
vim.g.root_spec = { "cwd" }
```

--------------------------------

### Configure nvim-cmp for R

Source: <https://www.lazyvim.org/extras/lang/r>

Adds the R completion source to the nvim-cmp configuration.

```lua
opts = function(_, opts)  
  opts.sources = opts.sources or {}  
  table.insert(opts.sources, { name = "cmp_r" })  
end  
```

```lua
{  
  "hrsh7th/nvim-cmp",  
  optional = true,  
  dependencies = { "R-nvim/cmp-r" },  
  opts = function(_, opts)  
    opts.sources = opts.sources or {}  
    table.insert(opts.sources, { name = "cmp_r" })  
  end,  
}  
```

--------------------------------

### Configure Telescope Keybindings

Source: <https://www.lazyvim.org/extras/editor/telescope>

Defines key mappings for various Telescope pickers including file searching, git operations, and system diagnostics. These mappings use the leader key to trigger specific search functions.

```lua
{ "<leader>fg", "<cmd>Telescope git_files<cr>", desc = "Find Files (git-files)" },
{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent" },
{ "<leader>gs", "<cmd>Telescope git_status<CR>", desc = "Status" },
{ "<leader>sd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" }
```

--------------------------------

### Define Telescope Custom Actions

Source: <https://www.lazyvim.org/extras/editor/telescope>

Sets up custom helper functions for file searching, including logic to handle hidden files and ignore patterns. It also defines a dynamic find command based on available system utilities like rg or fd.

```lua
local find_files_no_ignore = function() 
  local action_state = require("telescope.actions.state") 
  local line = action_state.get_current_line() 
  LazyVim.pick("find_files", { no_ignore = true, default_text = line })() 
end

local function find_command() 
  if 1 == vim.fn.executable("rg") then 
    return { "rg", "--files", "--color", "never", "-g", "!.git" } 
  end 
end
```

--------------------------------

### Configure ESLint LSP Server Settings

Source: <https://www.lazyvim.org/extras/linting/eslint>

Defines the nvim-lspconfig options for the ESLint server, including working directory modes and custom formatter registration via LazyVim.

```lua
opts = {
  ---@type table<string, vim.lsp.Config>
  servers = {
    eslint = {
      settings = {
        -- helps eslint find the eslintrc when it's placed in a subfolder instead of the cwd root
        workingDirectories = { mode = "auto" },
        format = auto_format,
      },
    },
  },
  setup = {
    eslint = function()
      if not auto_format then
        return
      end

      local formatter = LazyVim.lsp.formatter({
        name = "eslint: lsp",
        primary = false,
        priority = 200,
        filter = "eslint",
      })

      -- register the formatter with LazyVim
      LazyVim.format.register(formatter)
    end,
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  -- other settings removed for brevity
  opts = {
    ---@type table<string, vim.lsp.Config>
    servers = {
      eslint = {
        settings = {
          -- helps eslint find the eslintrc when it's placed in a subfolder instead of the cwd root
          workingDirectories = { mode = "auto" },
          format = auto_format,
        },
      },
      setup = {
        eslint = function()
          if not auto_format then
            return
          end

          local formatter = LazyVim.lsp.formatter({
            name = "eslint: lsp",
            primary = false,
            priority = 200,
            filter = "eslint",
          })

          -- register the formatter with LazyVim
          LazyVim.format.register(formatter)
        end,
      },
    },
  },
}
```

--------------------------------

### Configure nvim-lint for Haskell

Source: <https://www.lazyvim.org/extras/lang/haskell>

This snippet demonstrates how to set up the nvim-lint plugin to use 'hlint' for linting Haskell files. It defines an 'opts' table with 'linters_by_ft' to specify the linter for the 'haskell' filetype.

```lua
opts = {
  linters_by_ft = {
    haskell = { "hlint" },
  },
}
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      haskell = { "hlint" },
    },
  },
}
```

--------------------------------

### Define snacks.nvim Keybindings and Options (Lua)

Source: <https://www.lazyvim.org/extras/editor/snacks_picker>

Sets up the snacks.nvim plugin with various keybindings for different picker functionalities within LazyVim. This includes actions for finding files, git operations, searching buffers, and accessing command history. It requires the 'folke/snacks.nvim' plugin and LazyVim.

```lua
{
  "folke/snacks.nvim",
  opts = {
    picker = {
      win = {
        input = {
          keys = {
            ["<a-c>"] = {
              "toggle_cwd",
              mode = { "n", "i" },
            },
          },
        },
      },
      actions = {
        ---@param p snacks.Picker
        toggle_cwd = function(p)
          local root = LazyVim.root({ buf = p.input.filter.current_buf, normalize = true })
          local cwd = vim.fs.normalize((vim.uv or vim.loop).cwd() or ".")
          local current = p:cwd()
          p:set_cwd(current == root and cwd or root)
          p:find()
        end,
      },
    },
  },
  -- stylua: ignore
  keys = {
    { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>/", LazyVim.pick("grep"), desc = "Grep (Root Dir)" },
    { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader><space>", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
    -- find
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fB", function() Snacks.picker.buffers({ hidden = true, nofile = true }) end, desc = "Buffers (all)" },
    { "<leader>fc", LazyVim.pick.config_files(), desc = "Find Config File" },
    { "<leader>ff", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>fF", LazyVim.pick("files", { root = false }), desc = "Find Files (cwd)" },
    { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Files (git-files)" },
    { "<leader>fr", LazyVim.pick("oldfiles"), desc = "Recent" },
    { "<leader>fR", function() Snacks.picker.recent({ filter = { cwd = true }}) end, desc = "Recent (cwd)" },
    { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
    -- git
    { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (hunks)" },
    { "<leader>gD", function() Snacks.picker.git_diff({ base = "origin", group = true }) end, desc = "Git Diff (origin)" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
    { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
    { "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
    { "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
    { "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
    { "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },
    -- Grep
    { "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
    { "<leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
    { "<leader>sg", LazyVim.pick("live_grep"), desc = "Grep (Root Dir)" },
    { "<leader>sG", LazyVim.pick("live_grep", { root = false }), desc = "Grep (cwd)" },
    { "<leader>sp", function() Snacks.picker.lazy() end, desc = "Search for Plugin Spec" },
    { "<leader>sw", LazyVim.pick("grep_word"), desc = "Visual selection or word (Root Dir)", mode = { "n", "x" } },
    { "<leader>sW", LazyVim.pick("grep_word", { root = false }), desc = "Visual selection or word (cwd)", mode = { "n", "x" } },
    -- search
    { '<leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
    { '<leader>s/', function() Snacks.picker.search_history() end, desc = "Search History" },
    { "<leader>sa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
    { "<leader>sc", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader>sC", function() Snacks.picker.commands() end, desc = "Commands" },
    { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
    { "<leader>sh", function() Snacks.picker.help() end, desc = "Help Pages" },
  },
}
```

--------------------------------

### LazyVim Default Settings Configuration

Source: <https://www.lazyvim.org/configuration>

Shows the default configuration options for LazyVim, including settings for colorscheme loading, enabling/disabling default configurations for autocmds and keymaps, news notifications, and icon definitions.

```lua
{
  -- colorscheme can be a string like `catppuccin` or a function that will load the colorscheme
  ---@type string|fun()
  colorscheme = function()
    require("tokyonight").load()
  end,
  -- load the default settings
  defaults = {
    autocmds = true, -- lazyvim.config.autocmds
    keymaps = true, -- lazyvim.config.keymaps
    -- lazyvim.config.options can't be configured here since that's loaded before lazyvim setup
    -- if you want to disable loading options, add `package.loaded["lazyvim.config.options"] = true` to the top of your init.lua
  },
  news = {
    -- When enabled, NEWS.md will be shown when changed.
    -- This only contains big new features and breaking changes.
    lazyvim = true,
    -- Same but for Neovim's news.txt
    neovim = false,
  },
  -- icons used by other plugins
  icons = {
    misc = {
      dots = "󰇘",
    },
    ft = {
      octo = " ",
      gh = " ",
      ["markdown.gh"] = " ",
    },
    dap = {
      Stopped             = { "󰁕 ", "DiagnosticWarn", "DapStoppedLine" },
      Breakpoint          = " ",
      BreakpointCondition = " ",
      BreakpointRejected  = { " ", "DiagnosticError" },
      LogPoint            = ".>",
    },
    diagnostics = {
      Error = " ",
      Warn  = " ",
      Hint  = " ",
      Info  = " ",
    },
    git = {
      added    = " ",
      modified = " ",
      removed  = " ",
    },
    kinds = {
      Array         = " ",
      Boolean       = "󰨙 ",
      Class         = " ",
      Codeium       = "󰘦 ",
      Color         = " ",
      Control       = " ",
      Collapsed     = " ",
      Constant      = "󰏿 ",
      Constructor   = " ",
      Copilot       = " ",
      Enum          = " ",
      EnumMember    = " ",
      Event         = " ",
      Field         = " ",
      File          = " ",
      Folder        = " ",
      Function      = "󰊕 ",
      Interface     = " ",
      Key           = " ",
      Keyword       = " ",
      Method        = "󰊕 ",
      Module        = " ",
      Namespace     = "󰦮 ",
      Null          = " ",
      Number        = "󰎠 ",
      Object        = " ",
      Operator      = " ",
      Package       = " ",
      Property      = " ",
      Reference     = " ",
      Snippet       = "󱄽 ",
      String        = " ",
      Struct        = "󰆼 ",
      Supermaven    = " ",
      TabNine       = "󰏚 ",
      Text          = " ",
      TypeParameter = " ",
      Unit          = " ",
      Value         = " ",
      Variable      = "󰀫 ",
    },
  },
  ---@type table<string, string[]|boolean>?
  kind_filter = {
    default = {
      "Class",
      "Constructor",
      "Enum",
      "Field",
      "Function",
      "Interface",
      "Method",
      "Module",
      "Namespace",
      "Package",
      "Property",
      "Struct",
      "Trait",
    },
    markdown = false,
    help = false,
    -- you can specify a different filter for each filetype
    lua = {
      "Class",
      "Constructor",
      "Enum",
      "Field",
      "Function",
      "Interface",
      "Method",
      "Module",
      "Namespace",
      -- "Package", -- remove package since luals uses it for control flow structures
      "Property",
      "Struct",
      "Trait",
    },
  },
}

```

--------------------------------

### Configure nvim-dap Lua Adapter

Source: <https://www.lazyvim.org/extras/dap/nlua>

This snippet configures the 'nvim-dap' plugin to use a Lua adapter. It defines how to attach to running Neovim instances or run files directly, specifying host and port details. Dependencies include 'one-small-step-for-vimkind'.

```lua
{
  "mfussenegger/nvim-dap",
  dependencies = {
    {
      "jbyuki/one-small-step-for-vimkind",
      -- stylua: ignore
      config = function()
        local dap = require("dap")
        dap.adapters.nlua = function(callback, conf)
          local adapter = {
            type = "server",
            host = conf.host or "127.0.0.1",
            port = conf.port or 8086,
          }
          if conf.start_neovim then
            local dap_run = dap.run
            dap.run = function(c)
              adapter.port = c.port
              adapter.host = c.host
            end
            require("osv").run_this()
            dap.run = dap_run
          end
          callback(adapter)
        end
        dap.configurations.lua = {
          {
            type = "nlua",
            request = "attach",
            name = "Run this file",
            start_neovim = {},
          },
          {
            type = "nlua",
            request = "attach",
            name = "Attach to running Neovim instance (port = 8086)",
            port = 8086,
          },
        }
      end,
    },
  },
}
```

--------------------------------

### Configure nvim-lspconfig for OCaml

Source: <https://www.lazyvim.org/extras/lang/ocaml>

Configures the OCaml language server (ocamllsp) within nvim-lspconfig. It defines supported filetypes and root markers for project detection.

```lua
opts = {
  servers = {
    ocamllsp = {
      filetypes = {
        "ocaml",
        "ocaml.menhir",
        "ocaml.interface",
        "ocaml.ocamllex",
        "reason",
        "dune",
      },
      root_markers = {
        function(name) return name:match(".*%.opam$") end,
        "esy.json",
        "package.json",
        ".git",
        "dune-project",
        "dune-workspace",
        function(name) return name:match(".*%.ml$") end,
      },
    },
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ocamllsp = {
        filetypes = {
          "ocaml",
          "ocaml.menhir",
          "ocaml.interface",
          "ocaml.ocamllex",
          "reason",
          "dune",
        },
        root_markers = {
          function(name) return name:match(".*%.opam$") end,
          "esy.json",
          "package.json",
          ".git",
          "dune-project",
          "dune-workspace",
          function(name) return name:match(".*%.ml$") end,
        },
      },
    },
  },
}
```

--------------------------------

### Configure neotest for Haskell Test Adapters (Optional)

Source: <https://www.lazyvim.org/extras/lang/haskell>

Configures the neotest plugin to include the neotest-haskell adapter, enabling integrated testing for Haskell projects. This allows running tests directly from within Neovim.

```lua
opts = {
  adapters = {
    ["neotest-haskell"] = {},
  },
}
```

```lua
{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    { "mrcjkb/neotest-haskell" },
  },
  opts = {
    adapters = {
      ["neotest-haskell"] = {},
    },
  },
}
```

--------------------------------

### Configure LazyVim Global Options (Lua)

Source: <https://www.lazyvim.org/configuration/general>

This snippet demonstrates how to set global options for LazyVim using Lua. It covers essential configurations such as setting leader keys, enabling auto-formatting, customizing the UI, and defining behavior for completion engines and root directory detection. These options influence the overall behavior and user experience of the Neovim editor.

```lua
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- This file is automatically loaded by plugins.core
vim.g.mapleader = " "
vim.g.maplocalleader = "\"

-- LazyVim auto format
vim.g.autoformat = true

-- Snacks animations
-- Set to `false` to globally disable all snacks animations
vim.g.snacks_animate = true

-- LazyVim picker to use.
-- Can be one of: telescope, fzf
-- Leave it to "auto" to automatically use the picker
-- enabled with `:LazyExtras`
vim.g.lazyvim_picker = "auto"

-- LazyVim completion engine to use.
-- Can be one of: nvim-cmp, blink.cmp
-- Leave it to "auto" to automatically use the completion engine
-- enabled with `:LazyExtras`
vim.g.lazyvim_cmp = "auto"

-- if the completion engine supports the AI source,
-- use that instead of inline suggestions
vim.g.ai_cmp = true

-- LazyVim root dir detection
-- Each entry can be:
-- * the name of a detector function like `lsp` or `cwd`
-- * a pattern or array of patterns like `.git` or `lua`.
-- * a function with signature `function(buf) -> string|string[]`
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

-- Optionally setup the terminal to use
-- This sets `vim.o.shell` and does some additional configuration for:
-- * pwsh
-- * powershell
-- LazyVim.terminal.setup("pwsh")

-- Set LSP servers to be ignored when used with `util.root.detectors.lsp`
-- for detecting the LSP root
vim.g.root_lsp_ignore = { "copilot" }

-- Hide deprecation warnings
vim.g.deprecation_warnings = false

-- Show the current document symbols location from Trouble in lualine
-- You can disable this for a buffer by setting `vim.b.trouble_lualine = false`
vim.g.trouble_lualine = true

local opt = vim.opt

opt.autowrite = true -- Enable auto write
-- only set clipboard if not in ssh, to make sure the OSC 52
-- integration works automatically.
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus" -- Sync with system clipboard
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2 -- Hide * markup for bold and italic, but not markers with substitutions
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.cursorline = true -- Enable highlighting of the current line
opt.expandtab = true -- Use spaces instead of tabs
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " "
}
opt.foldlevel = 99
opt.foldmethod = "indent"
opt.foldtext = ""
opt.formatexpr = "v:lua.LazyVim.format.formatexpr()"
opt.formatoptions = "jcroqlnt" -- tcqj
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true -- Ignore case
opt.inccommand = "nosplit" -- preview incremental substitute
opt.jumpoptions = "view"
opt.laststatus = 3 -- global statusline
opt.linebreak = true -- Wrap lines at convenient points
opt.list = true -- Show some invisible characters (tabs...
opt.mouse = "a" -- Enable mouse mode
opt.number = true -- Print line number
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.relativenumber = true -- Relative line numbers
opt.ruler = false -- Disable the default ruler
opt.scrolloff = 4 -- Lines of context
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
opt.shiftround = true -- Round indent
opt.shiftwidth = 2 -- Size of an indent
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false -- Dont show mode since we have a statusline
opt.sidescrolloff = 8 -- Columns of context
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.smoothscroll = true
opt.spelllang = { "en" }
opt.splitbelow = true -- Put new windows below current
opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
opt.statuscolumn = "%!v:lua.LazyVim.statuscolumn()"
opt.tabstop = 2 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
opt.timeoutlen = vim.g.vscode and 1000 or 300 -- Lower than default (1000) to quickly trigger which-key
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200 -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.winminwidth = 5 -- Minimum window width

```

--------------------------------

### Implement LazyVim Auto Commands

Source: <https://www.lazyvim.org/configuration/general>

Sets up automated behaviors for Neovim, such as highlighting yanked text, resizing splits, restoring cursor position, and managing file-specific settings. These are organized into groups for easy management.

```lua
local function augroup(name)
  return vim.api.nvim_create_augroup("lazyvim_" .. name, { clear = true })
end

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    (vim.hl or vim.highlight).on_yank()
  end,
})

-- resize splits if window got resized
vim.api.nvim_create_autocmd({ "VimResized" }, {
  group = augroup("resize_splits"),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})
```

--------------------------------

### Configure LSP Keybindings and Server Settings

Source: <https://www.lazyvim.org/plugins/lsp>

Defines a comprehensive set of keybindings for LSP operations such as definition lookup, references, and code actions. It also includes specific configuration for lua_ls, including inlay hints and completion settings.

```lua
keys = {
  { "gd", vim.lsp.buf.definition, desc = "Goto Definition", has = "definition" },
  { "gr", vim.lsp.buf.references, desc = "References", nowait = true },
  { "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action", mode = { "n", "x" }, has = "codeAction" },
  { "<leader>cr", vim.lsp.buf.rename, desc = "Rename", has = "rename" }
},
lua_ls = {
  settings = {
    Lua = {
      hint = {
        enable = true,
        paramType = true
      }
    }
  }
}
```

--------------------------------

### Configure cmp-conjure for nvim-cmp

Source: <https://www.lazyvim.org/extras/lang/clojure>

This snippet sets up the cmp-conjure plugin to integrate Clojure REPL completions into nvim-cmp, providing a seamless autocompletion experience.

```lua
opts = nil
```

```lua
{
  "PaterJason/cmp-conjure",
}
```

--------------------------------

### Configure neotest-vstest

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Configures the neotest-vstest plugin to support running Dotnet tests within Neovim.

```lua
opts = nil
```

```lua
{
  "Nsidorenco/neotest-vstest",
}
```

--------------------------------

### Configure nvim-lspconfig for Docker servers

Source: <https://www.lazyvim.org/extras/lang/docker>

Configures the LSP client to use dockerls and docker_compose_language_service. This provides language server features for Docker and Docker Compose files.

```lua
opts = {
  servers = {
    dockerls = {},
    docker_compose_language_service = {},
  },
}
```

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      dockerls = {},
      docker_compose_language_service = {},
    },
  },
}
```

--------------------------------

### Configure snacks.nvim Terminal Options

Source: <https://www.lazyvim.org/plugins/util>

Sets up options for the snacks.nvim plugin, specifically configuring terminal window keybindings for navigation and hiding functionality. This allows for enhanced control within Neovim's integrated terminal.

```lua
opts = {
  bigfile = { enabled = true },
  quickfile = { enabled = true },
  terminal = {
    win = {
      keys = {
        nav_h = { "<C-h>", term_nav("h"), desc = "Go to Left Window", expr = true, mode = "t" },
        nav_j = { "<C-j>", term_nav("j"), desc = "Go to Lower Window", expr = true, mode = "t" },
        nav_k = { "<C-k>", term_nav("k"), desc = "Go to Upper Window", expr = true, mode = "t" },
        nav_l = { "<C-l>", term_nav("l"), desc = "Go to Right Window", expr = true, mode = "t" },
        hide_slash = { "<C-/>", "hide", desc = "Hide Terminal", mode = "t" },
        hide_underscore = { "<c-_>", "hide", desc = "which_key_ignore", mode = "t" },
      },
    },
  },
}
```

--------------------------------

### Configure none-ls.nvim for Kotlin

Source: <https://www.lazyvim.org/extras/lang/kotlin>

Integrates ktlint into none-ls.nvim to provide both formatting and diagnostic capabilities for Kotlin.

```lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.formatting.ktlint,
    nls.builtins.diagnostics.ktlint,
  })
end
```

```lua
{
  "nvimtools/none-ls.nvim",
  optional = true,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.formatting.ktlint,
      nls.builtins.diagnostics.ktlint,
    })
  end,
}
```

--------------------------------

### Configure Global LSP Keymaps in Neovim

Source: <https://www.lazyvim.org/configuration/keymaps>

This snippet demonstrates how to configure global keymaps for all LSP servers in Neovim using the nvim-lspconfig plugin. It shows how to add, disable, or conditionally set keymaps based on server capabilities.

```lua
{
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ['*'] = {
        keys = {
          -- Add or change a keymap
          { "K", vim.lsp.buf.hover, desc = "Hover" },
          -- Disable a keymap
          { "gd", false },
          -- Capability-based keymap (only set if server supports it)
          { "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action", has = "codeAction" },
        },
      },
    },
  },
}
```

--------------------------------

### Configure none-ls.nvim Sources and Formatters (Lua)

Source: <https://www.lazyvim.org/extras/lsp/none-ls>

Configures the none-ls.nvim plugin to include various formatting and diagnostic sources for languages like Fish, Lua, and Shell. It extends the default options with specific built-in formatters and diagnostic tools.

```Lua
opts = function(_, opts)
  local nls = require("null-ls")
  opts.root_dir = opts.root_dir
    or require("null-ls.utils").root_pattern(".null-ls-root", ".neoconf.json", "Makefile", ".git")
  opts.sources = vim.list_extend(opts.sources or {}, {
    nls.builtins.formatting.fish_indent,
    nls.builtins.diagnostics.fish,
    nls.builtins.formatting.stylua,
    nls.builtins.formatting.shfmt,
  })
end

```

--------------------------------

### Configure nvim-dap Debugger Support

Source: <https://www.lazyvim.org/extras/dap/core>

Defines the nvim-dap plugin specification, including dependencies like nvim-dap-ui and nvim-dap-virtual-text. It sets up essential keybindings for debugging operations and configures Mason integration and UI highlights.

```lua
{
  "mfussenegger/nvim-dap",
  recommended = true,
  desc = "Debugging support. Requires language specific adapters to be configured. (see lang extras)",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    { "theHamsta/nvim-dap-virtual-text", opts = {} },
  },
  keys = {
    { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, desc = "Breakpoint Condition" },
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
    { "<leader>dc", function() require("dap").continue() end, desc = "Run/Continue" },
    { "<leader>da", function() require("dap").continue({ before = get_args }) end, desc = "Run with Args" },
    { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to Cursor" },
    { "<leader>dg", function() require("dap").goto_() end, desc = "Go to Line (No Execute)" },
    { "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
    { "<leader>dj", function() require("dap").down() end, desc = "Down" },
    { "<leader>dk", function() require("dap").up() end, desc = "Up" },
    { "<leader>dl", function() require("dap").run_last() end, desc = "Run Last" },
    { "<leader>do", function() require("dap").step_out() end, desc = "Step Out" },
    { "<leader>dO", function() require("dap").step_over() end, desc = "Step Over" },
    { "<leader>dP", function() require("dap").pause() end, desc = "Pause" },
    { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
    { "<leader>ds", function() require("dap").session() end, desc = "Session" },
    { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
    { "<leader>dw", function() require("dap.ui.widgets").hover() end, desc = "Widgets" },
  },
  config = function()
    if LazyVim.has("mason-nvim-dap.nvim") then
      require("mason-nvim-dap").setup(LazyVim.opts("mason-nvim-dap.nvim"))
    end
    vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
    for name, sign in pairs(LazyVim.config.icons.dap) do
      sign = type(sign) == "table" and sign or { sign }
      vim.fn.sign_define("Dap" .. name, { text = sign[1], texthl = sign[2] or "DiagnosticInfo", linehl = sign[3], numhl = sign[3] })
    end
    local vscode = require("dap.ext.vscode")
    local json = require("plenary.json")
    vscode.json_decode = function(str) return vim.json.decode(json.json_strip_comments(str)) end
  end,
}
```

--------------------------------

### Configure conform.nvim for PHP Formatting

Source: <https://www.lazyvim.org/extras/lang/php>

Configures conform.nvim to use 'php_cs_fixer' for formatting PHP files. This ensures consistent code style across the project. This is an optional configuration.

```lua
opts = {
  formatters_by_ft = {
    php = { "php_cs_fixer" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      php = { "php_cs_fixer" },
    },
  },
}
```

--------------------------------

### Configure mini.ai for Advanced Text Objects

Source: <https://www.lazyvim.org/plugins/coding>

Configures mini.ai to extend Neovim's 'a' and 'i' text objects. This allows users to select arguments, function calls, and custom treesitter-based objects like blocks, functions, and classes.

```lua
opts = function()  
  local ai = require("mini.ai")  
  return {  
    n_lines = 500,  
    custom_textobjects = {  
      o = ai.gen_spec.treesitter({ -- code block  
        a = { "@block.outer", "@conditional.outer", "@loop.outer" },  
        i = { "@block.inner", "@conditional.inner", "@loop.inner" },  
      }),  
      f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }), -- function  
      c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }), -- class  
      t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" }, -- tags  
      d = { "%f[%d]%d+" }, -- digits  
      e = { -- Word with case  
        { "%u[%l%d]+%f[^%l%d]", "%f[%S][%l%d]+%f[^%l%d]", "%f[%P][%l%d]+%f[^%l%d]", "^[%l%d]+%f[^%l%d]" },  
        "^().*()$",  
      },  
      g = LazyVim.mini.ai_buffer, -- buffer  
      u = ai.gen_spec.function_call(), -- u for "Usage"  
      U = ai.gen_spec.function_call({ name_pattern = "[%w_]" }), -- without dot in function name  
    },  
  }  
end
```

--------------------------------

### Configure venv-selector.nvim for Virtual Environments

Source: <https://www.lazyvim.org/extras/lang/python>

Sets up the venv-selector.nvim plugin to manage Python virtual environments. It includes options to notify the user on activation and override default notifications, along with a keybinding for selecting virtual environments.

```lua
{
  "linux-cultist/venv-selector.nvim",
  cmd = "VenvSelect",
  opts = {
    options = {
      notify_user_on_venv_activation = true,
      override_notify = false,
    },
  },
  --  Call config for Python files and load the cached venv automatically
  ft = "python",
  keys = { { "<leader>cv", "<cmd>:VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" } },
}
```

--------------------------------

### Configure plenary.nvim

Source: <https://www.lazyvim.org/extras/editor/refactoring>

Configuration and specification for the plenary.nvim dependency.

```lua
opts = nil
{
  "nvim-lua/plenary.nvim",
  "nvim-treesitter/nvim-treesitter",
}
```

--------------------------------

### LazyVim yanky.nvim Plugin Specification (Lua)

Source: <https://www.lazyvim.org/extras/coding/yanky>

Defines the LazyVim plugin specification for yanky.nvim, marking it as recommended and providing a description. It includes configuration options for system clipboard and highlights, along with extensive key mappings for yank, paste, and history navigation.

```lua
{
  "gbprod/yanky.nvim",
  recommended = true,
  desc = "Better Yank/Paste",
  event = "LazyFile",
  opts = {
    system_clipboard = {
      sync_with_ring = not vim.env.SSH_CONNECTION,
    },
    highlight = { timer = 150 },
  },
  keys = {
    {
      "<leader>p",
      function() 
        if LazyVim.pick.picker.name == "telescope" then 
          require("telescope").extensions.yank_history.yank_history({})
        elseif LazyVim.pick.picker.name == "snacks" then 
          Snacks.picker.yanky()
        else 
          vim.cmd([[YankyRingHistory]])
        end
      end,
      mode = { "n", "x" },
      desc = "Open Yank History",
    },
        -- stylua: ignore
    { "y", "<Plug>(YankyYank)", mode = { "n", "x" }, desc = "Yank Text" },
    { "p", "<Plug>(YankyPutAfter)", mode = { "n", "x" }, desc = "Put Text After Cursor" },
    { "P", "<Plug>(YankyPutBefore)", mode = { "n", "x" }, desc = "Put Text Before Cursor" },
    { "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" }, desc = "Put Text After Selection" },
    { "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" }, desc = "Put Text Before Selection" },
    { "[y", "<Plug>(YankyCycleForward)", desc = "Cycle Forward Through Yank History" },
    { "]y", "<Plug>(YankyCycleBackward)", desc = "Cycle Backward Through Yank History" },
    { "]p", "<Plug>(YankyPutIndentAfterLinewise)", desc = "Put Indented After Cursor (Linewise)" },
    { "[p", "<Plug>(YankyPutIndentBeforeLinewise)", desc = "Put Indented Before Cursor (Linewise)" },
    { "]P", "<Plug>(YankyPutIndentAfterLinewise)", desc = "Put Indented After Cursor (Linewise)" },
    { "[P", "<Plug>(YankyPutIndentBeforeLinewise)", desc = "Put Indented Before Cursor (Linewise)" },
    { ">p", "<Plug>(YankyPutIndentAfterShiftRight)", desc = "Put and Indent Right" },
    { "<p", "<Plug>(YankyPutIndentAfterShiftLeft)", desc = "Put and Indent Left" },
    { ">P", "<Plug>(YankyPutIndentBeforeShiftRight)", desc = "Put Before and Indent Right" },
    { "<P", "<Plug>(YankyPutIndentBeforeShiftLeft)", desc = "Put Before and Indent Left" },
    { "=p", "<Plug>(YankyPutAfterFilter)", desc = "Put After Applying a Filter" },
    { "=P", "<Plug>(YankyPutBeforeFilter)", desc = "Put Before Applying a Filter" },
  },
}
```

--------------------------------

### Full Neo-tree LazyVim Plugin Specification

Source: <https://www.lazyvim.org/extras/editor/neo-tree>

A complete plugin specification for Lazy.nvim, including lazy-loading triggers, keybindings, and event handlers for file renaming integration.

```lua
{
  "nvim-neo-tree/neo-tree.nvim",
  cmd = "Neotree",
  keys = {
    { "<leader>fe", function() require("neo-tree.command").execute({ toggle = true, dir = LazyVim.root() }) end, desc = "Explorer NeoTree (Root Dir)" },
    { "<leader>fE", function() require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() }) end, desc = "Explorer NeoTree (cwd)" },
    { "<leader>e", "<leader>fe", desc = "Explorer NeoTree (Root Dir)", remap = true },
    { "<leader>E", "<leader>fE", desc = "Explorer NeoTree (cwd)", remap = true },
    { "<leader>ge", function() require("neo-tree.command").execute({ source = "git_status", toggle = true }) end, desc = "Git Explorer" },
    { "<leader>be", function() require("neo-tree.command").execute({ source = "buffers", toggle = true }) end, desc = "Buffer Explorer" },
  },
  deactivate = function() vim.cmd([[Neotree close]]) end,
  init = function()
    vim.api.nvim_create_autocmd("BufEnter", {
      group = vim.api.nvim_create_augroup("Neotree_start_directory", { clear = true }),
      desc = "Start Neo-tree with directory",
      once = true,
      callback = function()
        if package.loaded["neo-tree"] then return else
          local stats = vim.uv.fs_stat(vim.fn.argv(0))
          if stats and stats.type == "directory" then require("neo-tree") end
        end
      end,
    })
  end,
  config = function(_, opts)
    local function on_move(data) Snacks.rename.on_rename_file(data.source, data.destination) end
    local events = require("neo-tree.events")
    opts.event_handlers = opts.event_handlers or {}
    vim.list_extend(opts.event_handlers, { { event = events.FILE_MOVED, handler = on_move } })
  end
}
```

--------------------------------

### Configure cmp-nvim-lsp with Formatting and Ghost Text

Source: <https://www.lazyvim.org/extras/coding/nvim-cmp>

This Lua code configures the cmp-nvim-lsp plugin for Neovim. It includes custom formatting for completion entries, such as adding icons and truncating long text, and enables experimental ghost text display for AI completions. It relies on LazyVim utilities.

```lua
formatting = {
  format = function(entry, item)
    local icons = LazyVim.config.icons.kinds
    if icons[item.kind] then
      item.kind = icons[item.kind] .. item.kind
    end

    local widths = {
      abbr = vim.g.cmp_widths and vim.g.cmp_widths.abbr or 40,
      menu = vim.g.cmp_widths and vim.g.cmp_widths.menu or 30,
    }

    for key, width in pairs(widths) do
      if item[key] and vim.fn.strdisplaywidth(item[key]) > width then
        item[key] = vim.fn.strcharpart(item[key], 0, width - 1) .. "…"
      end
    end

    return item
  end,
},
experimental = {
  -- only show ghost text when we show ai completions
  ghost_text = vim.g.ai_cmp and {
    hl_group = "CmpGhostText",
  } or false,
},
sorting = defaults.sorting,
```

--------------------------------

### Configure R.nvim plugin

Source: <https://www.lazyvim.org/extras/lang/r>

Defines the options and full plugin specification for R.nvim, including keybindings for sending code to the R console and setting up which-key groups.

```lua
opts = {  
  R_args = { "--quiet", "--no-save" },  
  hook = {  
    on_filetype = function()  
      vim.keymap.set("n", "<Enter>", "<Plug>RDSendLine", { buffer = true })  
      vim.keymap.set("x", "<Enter>", "<Plug>RSendSelection", { buffer = true })  
  
      local wk = require("which-key")  
      wk.add({  
        buffer = true,  
        mode = { "n", "x" },  
        { "<localleader>a", group = "all" },  
        { "<localleader>b", group = "between marks" },  
        { "<localleader>c", group = "chunks" },  
        { "<localleader>f", group = "functions" },  
        { "<localleader>g", group = "goto" },  
        { "<localleader>i", group = "install" },  
        { "<localleader>k", group = "knit" },  
        { "<localleader>p", group = "paragraph" },  
        { "<localleader>q", group = "quarto" },  
        { "<localleader>r", group = "r general" },  
        { "<localleader>s", group = "split or send" },  
        { "<localleader>t", group = "terminal" },  
        { "<localleader>v", group = "view" },  
      })  
    end,  
  },  
  pdfviewer = "",  
}  
```

```lua
{  
  "R-nvim/R.nvim",  
  lazy = false,  
  opts = {  
    R_args = { "--quiet", "--no-save" },  
    hook = {  
      on_filetype = function()  
        vim.keymap.set("n", "<Enter>", "<Plug>RDSendLine", { buffer = true })  
        vim.keymap.set("x", "<Enter>", "<Plug>RSendSelection", { buffer = true })  
  
        local wk = require("which-key")  
        wk.add({  
          buffer = true,  
          mode = { "n", "x" },  
          { "<localleader>a", group = "all" },  
          { "<localleader>b", group = "between marks" },  
          { "<localleader>c", group = "chunks" },  
          { "<localleader>f", group = "functions" },  
          { "<localleader>g", group = "goto" },  
          { "<localleader>i", group = "install" },  
          { "<localleader>k", group = "knit" },  
          { "<localleader>p", group = "paragraph" },  
          { "<localleader>q", group = "quarto" },  
          { "<localleader>r", group = "r general" },  
          { "<localleader>s", group = "split or send" },  
          { "<localleader>t", group = "terminal" },  
          { "<localleader>v", group = "view" },  
        })  
      end,  
    },  
    pdfviewer = "",  
  },  
  config = function(_, opts)  
    vim.g.rout_follow_colorscheme = true  
    require("r").setup(opts)  
    require("r.pdf.generic").open = vim.ui.open  
  end,  
}  
```

--------------------------------

### Telescope Plugin Specification and Keybindings

Source: <https://www.lazyvim.org/extras/editor/telescope>

This snippet defines the LazyVim plugin specification for Telescope, including dependencies like telescope-fzf-native.nvim and global keybindings for common search operations.

```lua
{
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  version = false,
  dependencies = {
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = (build_cmd ~= "cmake") and "make"
        or "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
      enabled = build_cmd ~= nil,
      config = function(plugin)
        LazyVim.on_load("telescope.nvim", function()
          local ok, err = pcall(require("telescope").load_extension, "fzf")
          if not ok then
            local lib = plugin.dir .. "/build/libfzf." .. (LazyVim.is_win() and "dll" or "so")
            if not vim.uv.fs_stat(lib) then
              LazyVim.warn("`telescope-fzf-native.nvim` not built. Rebuilding...")
              require("lazy").build({ plugins = { plugin }, show = false }):wait(function()
                LazyVim.info("Rebuilding `telescope-fzf-native.nvim` done.\nPlease restart Neovim.")
              end)
            else
              LazyVim.error("Failed to load `telescope-fzf-native.nvim`:\n" .. err)
            end
          end
        end)
      end,
    },
  },
  keys = {
    { "<leader>,", "<cmd>Telescope buffers sort_mru=true sort_lastused=true<cr>", desc = "Switch Buffer" },
    { "<leader>/", LazyVim.pick("live_grep"), desc = "Grep (Root Dir)" },
    { "<leader>:", "<cmd>Telescope command_history<cr>", desc = "Command History" },
    { "<leader><space>", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>fb", "<cmd>Telescope buffers sort_mru=true sort_lastused=true ignore_current_buffer=true<cr>", desc = "Buffers" },
    { "<leader>fB", "<cmd>Telescope buffers<cr>", desc = "Buffers (all)" },
    { "<leader>fc", LazyVim.pick.config_files(), desc = "Find Config File" },
    { "<leader>ff", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>fF", LazyVim.pick("files", { root = false }), desc = "Find Files (cwd)" },
  }
}
```

--------------------------------

### Configure Dart Formatter (conform.nvim)

Source: <https://www.lazyvim.org/extras/lang/dart>

Sets up conform.nvim to use 'dart_format' for formatting Dart files. This ensures consistent code style across your Dart projects.

```lua
opts = {
  formatters_by_ft = {
    dart = { "dart_format" },
  },
}
```

```lua
{
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      dart = { "dart_format" },
    },
  },
}
```

--------------------------------

### Enable Blink.cmp Cmdline Completions

Source: <https://www.lazyvim.org/news>

This entry indicates that `blink.cmp`'s command-line completions have been enabled. This feature enhances the autocompletion experience for command-line input within Neovim.

```lua
-- Enabled blink.cmp cmdline completions
```

--------------------------------

### Octo.nvim Picker Configuration

Source: <https://www.lazyvim.org/extras/util/octo>

Configures the picker for octo.nvim, dynamically selecting between telescope.nvim, fzf-lua, or snacks.nvim based on availability. It also sets up an autocommand to preserve octo buffers in sessions.

```lua
opts = function(_, opts)
  vim.treesitter.language.register("markdown", "octo")
  if LazyVim.has_extra("editor.telescope") then
    opts.picker = "telescope"
  elseif LazyVim.has_extra("editor.fzf") then
    opts.picker = "fzf-lua"
  elseif LazyVim.has_extra("editor.snacks_picker") then
    opts.picker = "snacks"
  else
    LazyVim.error("`octo.nvim` requires `telescope.nvim` or `fzf-lua` or `snacks.nvim`")
  end

  -- Keep some empty windows in sessions
  vim.api.nvim_create_autocmd("ExitPre", {
    group = vim.api.nvim_create_augroup("octo_exit_pre", { clear = true }),
    callback = function(ev)
      local keep = { "octo" }
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.tbl_contains(keep, vim.bo[buf].filetype) then
          vim.bo[buf].buftype = "" -- set buftype to empty to keep the window
        end
      end
    end,
  })
end
```

```lua
{
  "pwntester/octo.nvim",
  opts = function(_, opts)
    vim.treesitter.language.register("markdown", "octo")
    if LazyVim.has_extra("editor.telescope") then
      opts.picker = "telescope"
    elseif LazyVim.has_extra("editor.fzf") then
      opts.picker = "fzf-lua"
    elseif LazyVim.has_extra("editor.snacks_picker") then
      opts.picker = "snacks"
    else
      LazyVim.error("`octo.nvim` requires `telescope.nvim` or `fzf-lua` or `snacks.nvim`")
    end

    -- Keep some empty windows in sessions
    vim.api.nvim_create_autocmd("ExitPre", {
      group = vim.api.nvim_create_augroup("octo_exit_pre", { clear = true }),
      callback = function(ev)
        local keep = { "octo" }
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          if vim.tbl_contains(keep, vim.bo[buf].filetype) then
            vim.bo[buf].buftype = "" -- set buftype to empty to keep the window
          end
        end
      end,
    })
  end,
}
```

--------------------------------

### Configure nvim-lspconfig for Ansible

Source: <https://www.lazyvim.org/extras/lang/ansible>

Sets up the ansiblels language server within nvim-lspconfig. This ensures Ansible-specific language features are available in the editor.

```lua
opts = { servers = { ansiblels = {}, }, }
```

```lua
{ "neovim/nvim-lspconfig", opts = { servers = { ansiblels = {}, }, }, }
```

--------------------------------

### Configure nvim-dap for Python Debugging

Source: <https://www.lazyvim.org/extras/lang/python>

Sets up the nvim-dap plugin with Python support using the nvim-dap-python extension. It defines keybindings for debugging Python methods and classes and configures the debug adapter.

```lua
opts = nil
```

```lua
{
  "mfussenegger/nvim-dap",
  optional = true,
  dependencies = {
    "mfussenegger/nvim-dap-python",
    -- stylua: ignore
    keys = {
      { "<leader>dPt", function() require('dap-python').test_method() end, desc = "Debug Method", ft = "python" },
      { "<leader>dPc", function() require('dap-python').test_class() end, desc = "Debug Class", ft = "python" },
    },
    config = function() 
      require("dap-python").setup("debugpy-adapter") 
    end,
  },
}
```

--------------------------------

### Full nvim-lint plugin specification

Source: <https://www.lazyvim.org/plugins/linting>

Provides the complete plugin specification for LazyVim, including the configuration of events, filetype mappings, and the custom logic for running linters. It includes a debounce function to optimize performance and conditional linter execution.

```lua
{
  "mfussenegger/nvim-lint",
  event = "LazyFile",
  opts = {
    events = { "BufWritePost", "BufReadPost", "InsertLeave" },
    linters_by_ft = {
      fish = { "fish" },
    },
    linters = {},
  },
  config = function(_, opts)
    local M = {}
    local lint = require("lint")
    for name, linter in pairs(opts.linters) do
      if type(linter) == "table" and type(lint.linters[name]) == "table" then
        lint.linters[name] = vim.tbl_deep_extend("force", lint.linters[name], linter)
        if type(linter.prepend_args) == "table" then
          lint.linters[name].args = lint.linters[name].args or {}
          vim.list_extend(lint.linters[name].args, linter.prepend_args)
        end
      else
        lint.linters[name] = linter
      end
    end
    lint.linters_by_ft = opts.linters_by_ft
    function M.debounce(ms, fn)
      local timer = vim.uv.new_timer()
      return function(...)
        local argv = { ... }
        timer:start(ms, 0, function()
          timer:stop()
          vim.schedule_wrap(fn)(unpack(argv))
        end)
      end
    end
    function M.lint()
      local names = lint._resolve_linter_by_ft(vim.bo.filetype)
      names = vim.list_extend({}, names)
      if #names == 0 then
        vim.list_extend(names, lint.linters_by_ft["_"] or {})
      end
      vim.list_extend(names, lint.linters_by_ft["*"] or {})
      local ctx = { filename = vim.api.nvim_buf_get_name(0) }
      ctx.dirname = vim.fn.fnamemodify(ctx.filename, ":h")
      names = vim.tbl_filter(function(name)
        local linter = lint.linters[name]
        if not linter then
          LazyVim.warn("Linter not found: " .. name, { title = "nvim-lint" })
        end
        return linter and not (type(linter) == "table" and linter.condition and not linter.condition(ctx))
      end, names)
      if #names > 0 then
        lint.try_lint(names)
      end
    end
    vim.api.nvim_create_autocmd(opts.events, {
      group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
      callback = M.debounce(100, M.lint),
    })
  end,
}
```

--------------------------------

### Configure nvim-lint for SQL File Linting

Source: <https://www.lazyvim.org/extras/lang/sql>

This snippet configures nvim-lint to enable the 'sqlfluff' linter for SQL files. It iterates through a list of SQL file types (`sql_ft`) and ensures that 'sqlfluff' is added to the linters for each. This requires the nvim-lint plugin.

```lua
opts = function(_, opts) 
  for _, ft in ipairs(sql_ft) do 
    opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {} 
    table.insert(opts.linters_by_ft[ft], "sqlfluff") 
  end 
end
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = function(_, opts) 
    for _, ft in ipairs(sql_ft) do 
      opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {} 
      table.insert(opts.linters_by_ft[ft], "sqlfluff") 
    end 
  end,
}
```

--------------------------------

### Configure edgy.nvim for Copilot Chat Panel

Source: <https://www.lazyvim.org/extras/ai/copilot-chat>

Adds a 'Copilot Chat' panel to the right side of the edgy.nvim window. This configuration is optional and specifies the title and width of the panel.

```lua
opts = function(_, opts)  
  opts.right = opts.right or {}  
  table.insert(opts.right, {  
    ft = "copilot-chat",  
    title = "Copilot Chat",  
    size = { width = 50 },  
  })  
end  

```

```lua
{  
  "folke/edgy.nvim",  
  optional = true,  
  opts = function(_, opts)  
    opts.right = opts.right or {}  
    table.insert(opts.right, {  
      ft = "copilot-chat",  
      title = "Copilot Chat",  
      size = { width = 50 },  
    })  
  end,  
}  

```

--------------------------------

### Configure Python LSP Server in LazyVim

Source: <https://www.lazyvim.org/extras/lang/python>

Sets the Language Server Protocol (LSP) to be used for Python development. Options include 'pyright' and 'basedpyright'. This configuration is typically placed in your lua/config/options.lua file.

```lua
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
```

--------------------------------

### LazyVim conform.nvim Plugin Configuration

Source: <https://www.lazyvim.org/plugins/formatting>

This Lua code configures the 'stevearc/conform.nvim' plugin within LazyVim. It specifies dependencies, lazy loading, commands, key mappings for formatting, and registers conform.nvim as a primary formatting source upon initialization.

```lua
{  
  "stevearc/conform.nvim",  
  dependencies = { "mason.nvim" },  
  lazy = true,  
  cmd = "ConformInfo",  
  keys = {  
    {  
      "<leader>cF",  
      function()  
        require("conform").format({ formatters = { "injected" }, timeout_ms = 3000 })  
      end,  
      mode = { "n", "x" },  
      desc = "Format Injected Langs",  
    },  
  },  
  init = function()  
    -- Install the conform formatter on VeryLazy  
    LazyVim.on_very_lazy(function()  
      LazyVim.format.register({  
        name = "conform.nvim",  
        priority = 100,  
        primary = true,  
        format = function(buf)  
          require("conform").format({ bufnr = buf })  
        end,  
        sources = function(buf)  
          local ret = require("conform").list_formatters(buf)  
          ---@param v conform.FormatterInfo  
          return vim.tbl_map(function(v)  
            return v.name  
          end, ret)  
        end,  
      })  
    end)  
  end,  
  opts = function()  
    local plugin = require("lazy.core.config").plugins["conform.nvim"]  
    if plugin.config ~= M.setup then  
      LazyVim.error({"Don't set `plugin.config` for `conform.nvim`.\n",  
        "This will break **LazyVim** formatting.\n",  
        "Please refer to the docs at https://www.lazyvim.org/plugins/formatting"  
      }, { title = "LazyVim" })  
    end  
    ---@type conform.setupOpts  
    local opts = {  
      default_format_opts = {  
        timeout_ms = 3000,  
        async = false, -- not recommended to change  
        quiet = false, -- not recommended to change  
        lsp_format = "fallback", -- not recommended to change  
      },  
      formatters_by_ft = {  
        lua = { "stylua" },  
        fish = { "fish_indent" },  
        sh = { "shfmt" },  
      },  
      -- The options you set here will be merged with the builtin formatters.  
      -- You can also define any custom formatters here.  
      ---@type table<string, conform.FormatterConfigOverride|fun(bufnr: integer): nil|conform.FormatterConfigOverride>  
      formatters = {  
        injected = { options = { ignore_errors = true } },  
        -- # Example of using dprint only when a dprint.json file is present  
        -- dprint = {  
        --   condition = function(ctx)  
        --     return vim.fs.find({ "dprint.json" }, { path = ctx.filename, upward = true })[1]  
        --   end,  
        -- },  
        --  
        -- # Example of using shfmt with extra args  
        -- shfmt = {  
        --   prepend_args = { "-i", "2", "-ci" },  
        -- },  
      },  
    }  
    return opts  
  end,  
  config = M.setup,  
}  

```

--------------------------------

### Configure trouble.nvim for LSP Diagnostics

Source: <https://www.lazyvim.org/plugins/editor>

This configuration sets up trouble.nvim to display LSP diagnostics in a right-aligned window. It defines the modes and window position for the LSP diagnostic view.

```lua
opts = {
  modes = {
    lsp = {
      win = { position = "right" },
    },
  },
}
```

```lua
{
  "folke/trouble.nvim",
  cmd = { "Trouble" },
  opts = {
    modes = {
      lsp = {
        win = { position = "right" },
      },
    },
  },
  keys = {
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
    { "<leader>cs", "<cmd>Trouble symbols toggle<cr>", desc = "Symbols (Trouble)" },
    { "<leader>cS", "<cmd>Trouble lsp toggle<cr>", desc = "LSP references/definitions/... (Trouble)" },
    { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
    { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
    {
      "[q",
      function()
        if require("trouble").is_open() then
          require("trouble").prev({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cprev)
          if not ok then
            vim.notify(err, vim.log.levels.ERROR)
          end
        end
      end,
      desc = "Previous Trouble/Quickfix Item",
    },
    {
      "]q",
      function()
        if require("trouble").is_open() then
          require("trouble").next({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cnext)
          if not ok then
            vim.notify(err, vim.log.levels.ERROR)
          end
        end
      end,
      desc = "Next Trouble/Quickfix Item",
    },
  },
}
```

--------------------------------

### Configure neotest with Elixir Adapter

Source: <https://www.lazyvim.org/extras/lang/elixir>

Integrates the neotest-elixir adapter into the neotest plugin, enabling it to discover and run Elixir tests. This is an optional configuration.

```lua
opts = {
  adapters = {
    ["neotest-elixir"] = {},
  },
}
```

```lua
{
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "jfpedroza/neotest-elixir",
  },
  opts = {
    adapters = {
      ["neotest-elixir"] = {},
    },
  },
}
```

--------------------------------

### Modify Plugin Configuration (Trouble.nvim)

Source: <https://www.lazyvim.org/configuration/examples>

Demonstrates how to override or disable existing LazyVim plugins. Here, we show how to enable a specific option for `trouble.nvim` and how to disable it entirely.

```lua
-- change trouble config
{
  "folke/trouble.nvim",
  -- opts will be merged with the parent spec
  opts = { use_diagnostic_signs = true },
},

-- disable trouble
{ "folke/trouble.nvim", enabled = false }
```

--------------------------------

### Configure Catppuccin Colorscheme in LazyVim

Source: <https://www.lazyvim.org/plugins/colorscheme>

This snippet details the configuration for the Catppuccin colorscheme in LazyVim. It includes extensive options for LSP styling and integrations with various plugins like aerial, alpha, cmp, and more. The configuration also includes optional integration with bufferline.nvim.

```lua
opts = {
  lsp_styles = {
    underlines = {
      errors = { "undercurl" },
      hints = { "undercurl" },
      warnings = { "undercurl" },
      information = { "undercurl" },
    },
  },
  integrations = {
    aerial = true,
    alpha = true,
    cmp = true,
    dashboard = true,
    flash = true,
    fzf = true,
    grug_far = true,
    gitsigns = true,
    headlines = true,
    illuminate = true,
    indent_blankline = { enabled = true },
    leap = true,
    lsp_trouble = true,
    mason = true,
    mini = true,
    navic = { enabled = true, custom_bg = "lualine" },
    neotest = true,
    neotree = true,
    noice = true,
    notify = true,
    snacks = true,
    telescope = true,
    treesitter_context = true,
    which_key = true,
  },
}
```

```lua
{
  "catppuccin/nvim",
  lazy = true,
  name = "catppuccin",
  opts = {
    lsp_styles = {
      underlines = {
        errors = { "undercurl" },
        hints = { "undercurl" },
        warnings = { "undercurl" },
        information = { "undercurl" },
      },
    },
    integrations = {
      aerial = true,
      alpha = true,
      cmp = true,
      dashboard = true,
      flash = true,
      fzf = true,
      grug_far = true,
      gitsigns = true,
      headlines = true,
      illuminate = true,
      indent_blankline = { enabled = true },
      leap = true,
      lsp_trouble = true,
      mason = true,
      mini = true,
      navic = { enabled = true, custom_bg = "lualine" },
      neotest = true,
      neotree = true,
      noice = true,
      notify = true,
      snacks = true,
      telescope = true,
      treesitter_context = true,
      which_key = true,
    },
  },
  specs = {
    {
      "akinsho/bufferline.nvim",
      optional = true,
      opts = function(_, opts)
        if (vim.g.colors_name or ""):find("catppuccin") then
          opts.highlights = require("catppuccin.special.bufferline").get_theme()
        end
      end,
    },
  },
}
```

--------------------------------

### Configure neotest-testthat

Source: <https://www.lazyvim.org/extras/lang/r>

Integration for running R testthat tests using neotest.

```lua
opts = nil
```

```lua
{  
  "shunsambongi/neotest-testthat",  
}  
```

--------------------------------

### Configure vimtex Plugin for TeX Files

Source: <https://www.lazyvim.org/extras/lang/tex>

This configuration sets up the vimtex plugin for enhanced LaTeX support in Neovim. It disables the default 'K' mapping to avoid conflicts with LSP hover and configures the quickfix method based on the availability of 'pplatex'.

```lua
opts = {}

```

```lua
{ 
  "lervag/vimtex", 
  lazy = false, -- lazy-loading will disable inverse search 
  config = function() 
    vim.g.vimtex_mappings_disable = { ["n"] = { "K" } } -- disable `K` as it conflicts with LSP hover 
    vim.g.vimtex_quickfix_method = vim.fn.executable("pplatex") == 1 and "pplatex" or "latexlog" 
  end, 
  keys = { 
    { "<localLeader>l", "", desc = "+vimtex", ft = "tex" }, 
  }, 
}
```

--------------------------------

### Configure omnisharp-extended-lsp.nvim

Source: <https://www.lazyvim.org/extras/lang/dotnet>

Defines the plugin specification for omnisharp-extended-lsp.nvim, which provides extended LSP functionality for OmniSharp.

```lua
opts = nil
```

```lua
{ "Hoffs/omnisharp-extended-lsp.nvim", lazy = true }
```

--------------------------------

### Configure Neotest with Plenary Adapter (Lua)

Source: <https://www.lazyvim.org/extras/test/core>

This Lua code snippet configures Neotest to use the neotest-plenary adapter. It specifies the necessary plugins and their options within a LazyVim configuration file.

```lua
return {
  { "nvim-neotest/neotest-plenary" },
  {
    "nvim-neotest/neotest",
    opts = { adapters = { "neotest-plenary" } },
  },
}
```

--------------------------------

### LazyVim Plugin Management and UI Configuration (Lua)

Source: <https://www.lazyvim.org/extras/ui/dashboard-nvim>

This Lua code configures the LazyVim plugin manager. It defines actions for navigation and quitting, sets up a footer to display plugin loading statistics, and formats button descriptions. It also includes an autocommand to trigger a UI event after the LazyVim window is closed.

```lua
{
  action = "Lazy",                                           desc = " Lazy",            icon = "󰒲 ", key = "l" 
},
{
  action = function() vim.api.nvim_input("<cmd>qa<cr>") end, desc = " Quit",            icon = " ", key = "q"
},
footer = function()  
  local stats = require("lazy").stats()  
  local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)  
  return { "⚡ Neovim loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms" }
end,

for _, button in ipairs(opts.config.center) do  
  button.desc = button.desc .. string.rep(" ", 43 - #button.desc)  
  button.key_format = "  %s"
end

if vim.o.filetype == "lazy" then  
  vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(vim.api.nvim_get_current_win()),
    once = true,
    callback = function()  
      vim.schedule(function()  
        vim.api.nvim_exec_autocmds("UIEnter", { group = "dashboard" })
      end)
    end,
  })
end

return opts
```

--------------------------------

### Configure Lualine Options and Sections

Source: <https://www.lazyvim.org/plugins/ui>

This snippet defines the lualine configuration function, setting up themes, global status, and various sections including mode, branch, diagnostics, and file-specific information. It also handles conditional integration with plugins like Trouble and Noice.

```lua
opts = function() local lualine_require = require("lualine_require") lualine_require.require = require local icons = LazyVim.config.icons vim.o.laststatus = vim.g.lualine_laststatus local opts = { options = { theme = "auto", globalstatus = vim.o.laststatus == 3, disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } }, }, sections = { lualine_a = { "mode" }, lualine_b = { "branch" }, lualine_c = { LazyVim.lualine.root_dir(), { "diagnostics", symbols = { error = icons.diagnostics.Error, warn = icons.diagnostics.Warn, info = icons.diagnostics.Info, hint = icons.diagnostics.Hint, }, }, { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } }, { LazyVim.lualine.pretty_path() }, }, lualine_x = { Snacks.profiler.status(), { function() return require("noice").api.status.command.get() end, cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end, color = function() return { fg = Snacks.util.color("Statement") } end, }, { function() return require("noice").api.status.mode.get() end, cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end, color = function() return { fg = Snacks.util.color("Constant") } end, }, { function() return "  " .. require("dap").status() end, cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end, color = function() return { fg = Snacks.util.color("Debug") } end, }, { require("lazy.status").updates, cond = require("lazy.status").has_updates, color = function() return { fg = Snacks.util.color("Special") } end, }, { "diff", symbols = { added = icons.git.added, modified = icons.git.modified, removed = icons.git.removed, }, source = function() local gitsigns = vim.b.gitsigns_status_dict if gitsigns then return { added = gitsigns.added, modified = gitsigns.changed, removed = gitsigns.removed, } end end, }, }, lualine_y = { { "progress", separator = " ", padding = { left = 1, right = 0 } }, { "location", padding = { left = 0, right = 1 } }, }, lualine_z = { function() return " " .. os.date("%R") end, }, }, extensions = { "neo-tree", "lazy", "fzf" }, } if vim.g.trouble_lualine and LazyVim.has("trouble.nvim") then local trouble = require("trouble") local symbols = trouble.statusline({ mode = "symbols", groups = {}, title = false, filter = { range = true }, format = "{kind_icon}{symbol.name:Normal}", hl_group = "lualine_c_normal", }) table.insert(opts.sections.lualine_c, { symbols and symbols.get, cond = function() return vim.b.trouble_lualine ~= false and symbols.has() end, }) end return opts end
```

--------------------------------

### Configure blink.cmp Options in Lua

Source: <https://www.lazyvim.org/extras/coding/blink>

This Lua code snippet defines the configuration options for the blink.cmp Neovim plugin. It sets up completion presets, appearance settings like nerd font variants, auto-show documentation, and ghost text. It also configures completion sources, command-line completion, and custom keymaps.

```lua
opts = {
  snippets = {
    preset = "default",
  },

  appearance = {
    -- sets the fallback highlight groups to nvim-cmp's highlight groups
    -- useful for when your theme doesn't support blink.cmp
    -- will be removed in a future release, assuming themes add support
    use_nvim_cmp_as_default = false,
    -- set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
    -- adjusts spacing to ensure icons are aligned
    nerd_font_variant = "mono",
  },

  completion = {
    accept = {
      -- experimental auto-brackets support
      auto_brackets = {
        enabled = true,
      },
    },
    menu = {
      draw = {
        treesitter = { "lsp" },
      },
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
    },
    ghost_text = {
      enabled = vim.g.ai_cmp,
    },
  },

  -- experimental signature help support
  -- signature = { enabled = true },

  sources = {
    -- adding any nvim-cmp sources here will enable them
    -- with blink.compat
    compat = {},
    default = { "lsp", "path", "snippets", "buffer" },
  },

  cmdline = {
    enabled = true,
    keymap = {
      preset = "cmdline",
      ["<Right>"] = false,
      ["<Left>"] = false,
    },
    completion = {
      list = { selection = { preselect = false } },
      menu = {
        auto_show = function(ctx)
          return vim.fn.getcmdtype() == ":"
        end,
      },
      ghost_text = { enabled = true },
    },
  },

  keymap = {
    preset = "enter",
    ["<C-y>"] = { "select_and_accept" },
  },
}

```

--------------------------------

### Configure nvim-lspconfig for Ruby Servers

Source: <https://www.lazyvim.org/extras/lang/ruby>

Defines the configuration for various Ruby LSP servers including ruby_lsp, solargraph, rubocop, and standardrb.

```lua
opts = {
  servers = {
    ruby_lsp = {
      enabled = lsp == "ruby_lsp",
    },
    solargraph = {
      enabled = lsp == "solargraph",
    },
    rubocop = {
      enabled = formatter == "rubocop" and lsp ~= "solargraph",
    },
    standardrb = {
      enabled = formatter == "standardrb",
    },
  },
}

{
  "neovim/nvim-lspconfig",
  ---@type PluginLspOpts
  opts = {
    servers = {
      ruby_lsp = {
        enabled = lsp == "ruby_lsp",
      },
      solargraph = {
        enabled = lsp == "solargraph",
      },
      rubocop = {
        enabled = formatter == "rubocop" and lsp ~= "solargraph",
      },
      standardrb = {
        enabled = formatter == "standardrb",
      },
    },
  },
}
```

--------------------------------

### Configure nvim-treesitter for Astro

Source: <https://www.lazyvim.org/extras/lang/astro>

Defines the treesitter ensure_installed list to include Astro and CSS parsers. This ensures proper syntax highlighting for Astro files.

```lua
opts = { ensure_installed = { "astro", "css" } }
```

```lua
{
  "nvim-treesitter/nvim-treesitter",
  opts = { ensure_installed = { "astro", "css" } },
}
```

--------------------------------

### Configure tailwindcss-colorizer-cmp.nvim

Source: <https://www.lazyvim.org/extras/lang/tailwind>

This snippet shows the basic configuration for the tailwindcss-colorizer-cmp.nvim plugin, which provides color previews for Tailwind CSS classes within the editor. It accepts an empty options table for default settings.

```lua
opts = {}

```

```lua
{ "roobert/tailwindcss-colorizer-cmp.nvim", opts = {} }

```

--------------------------------

### Integrate Tabnine into nvim-cmp Sources

Source: <https://www.lazyvim.org/extras/ai/tabnine>

Configures nvim-cmp to include 'cmp_tabnine' as a completion source. This allows Tabnine's suggestions to be displayed within the nvim-cmp UI. It also customizes the formatting to hide completion percentages for Tabnine entries.

```lua
opts = function(_, opts)
  table.insert(opts.sources, 1, {
    name = "cmp_tabnine",
    group_index = 1,
    priority = 100,
  })

  opts.formatting.format = LazyVim.inject.args(opts.formatting.format, function(entry, item)
    -- Hide percentage in the menu
    if entry.source.name == "cmp_tabnine" then
      item.menu = ""
    end
  end)
end
```

```lua
{
  "hrsh7th/nvim-cmp",
  optional = true,
  dependencies = { "tzachar/cmp-tabnine" },
  ---@param opts cmp.ConfigSchema
  opts = function(_, opts)
    table.insert(opts.sources, 1, {
      name = "cmp_tabnine",
      group_index = 1,
      priority = 100,
    })

    opts.formatting.format = LazyVim.inject.args(opts.formatting.format, function(entry, item)
      -- Hide percentage in the menu
      if entry.source.name == "cmp_tabnine" then
        item.menu = ""
      end
    end)
  end,
}
```

--------------------------------

### Configure Dart Test Runner (neotest-dart)

Source: <https://www.lazyvim.org/extras/lang/dart>

Basic configuration for the neotest-dart plugin, which integrates Dart testing capabilities with neotest. No specific options are set here, relying on defaults.

```lua
opts = nil
```

```lua
{
  "sidlatau/neotest-dart",
}
```

--------------------------------

### Configure smear-cursor.nvim in LazyVim

Source: <https://www.lazyvim.org/extras/ui/smear-cursor>

Provides the default options and the full plugin specification for smear-cursor.nvim. It includes logic to disable mini.animate cursor animations when smear-cursor is active.

```lua
opts = { hide_target_hack = true, cursor_color = "none" }
```

```lua
{
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  cond = vim.g.neovide == nil,
  opts = {
    hide_target_hack = true,
    cursor_color = "none",
  },
  specs = {
    { "nvim-mini/mini.animate", optional = true, opts = { cursor = { enable = false } } }
  }
}
```

--------------------------------

### Configure conform.nvim for Gleam Formatting

Source: <https://www.lazyvim.org/extras/lang/gleam>

This snippet configures the conform.nvim plugin to use the 'gleam' formatter for Gleam files. This ensures that Gleam code is automatically formatted according to project standards upon saving.

```lua
opts = {
  formatters_by_ft = {
    gleam = { "gleam" },
  },
}
```

```lua
{
  "conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      gleam = { "gleam" },
    },
  },
}
```

--------------------------------

### LazyVim Lualine Plugin Specification

Source: <https://www.lazyvim.org/plugins/ui>

This snippet shows the lazy.nvim plugin specification for lualine, including initialization logic to handle status line visibility during startup and the lazy-loading configuration.

```lua
{
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  init = function()
    vim.g.lualine_laststatus = vim.o.laststatus
    if vim.fn.argc(-1) > 0 then
      vim.o.statusline = " "
    else
      vim.o.laststatus = 0
    end
  end,
  opts = function() ... end
}
```

--------------------------------

### Configure Gitsigns Options and Keybindings

Source: <https://www.lazyvim.org/plugins/editor>

Defines the visual signs for git status and sets up keybindings for hunk navigation, staging, and blame functionality within the Neovim editor.

```lua
opts = {  
  signs = {  
    add = { text = "▎" },  
    change = { text = "▎" },  
    delete = { text = "" },  
    topdelete = { text = "" },  
    changedelete = { text = "▎" },  
    untracked = { text = "▎" },  
  },  
  signs_staged = {  
    add = { text = "▎" },  
    change = { text = "▎" },  
    delete = { text = "" },  
    topdelete = { text = "" },  
    changedelete = { text = "▎" },  
  },  
  on_attach = function(buffer)  
    local gs = package.loaded.gitsigns  
  
    local function map(mode, l, r, desc)  
      vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })  
    end  
  
    map("n", "]h", function()  
      if vim.wo.diff then  
        vim.cmd.normal({ "]c", bang = true })  
      else  
        gs.nav_hunk("next")  
      end  
    end, "Next Hunk")  
    map("n", "[h", function()  
      if vim.wo.diff then  
        vim.cmd.normal({ "[c", bang = true })  
      else  
        gs.nav_hunk("prev")  
      end  
    end, "Prev Hunk")  
    map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")  
    map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")  
    map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")  
    map({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")  
    map("n", "<leader>ghS", gs.stage_buffer, "Stage Buffer")  
    map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")  
    map("n", "<leader>ghR", gs.reset_buffer, "Reset Buffer")  
    map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")  
    map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")  
    map("n", "<leader>ghB", function() gs.blame() end, "Blame Buffer")  
    map("n", "<leader>ghd", gs.diffthis, "Diff This")  
    map("n", "<leader>ghD", function() gs.diffthis("~") end, "Diff This ~")  
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")  
  end,  
}
```

```lua
{
  "lewis6991/gitsigns.nvim",
  event = "LazyFile",
  opts = {
    signs = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
      untracked = { text = "▎" },
    },
    signs_staged = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
    },
    on_attach = function(buffer)
      local gs = package.loaded.gitsigns
      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
      end
      map("n", "]h", function() gs.nav_hunk("next") end, "Next Hunk")
      map("n", "[h", function() gs.nav_hunk("prev") end, "Prev Hunk")
      -- ... additional mappings ...
    end,
  },
}
```

--------------------------------

### Configure nvim-lint for CMake Linting

Source: <https://www.lazyvim.org/extras/lang/cmake>

Sets up nvim-lint to use 'cmakelint' for CMake files, enabling automated code style checking and adherence to CMake best practices.

```lua
opts = {
  linters_by_ft = {
    cmake = { "cmakelint" },
  },
}
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      cmake = { "cmakelint" },
    },
  },
}
```

--------------------------------

### Configure render-markdown.nvim

Source: <https://www.lazyvim.org/extras/lang/markdown>

Configures visual rendering options for Markdown, including code blocks, headings, and checkboxes.

```lua
opts = {
  code = {
    sign = false,
    width = "block",
    right_pad = 1,
  },
  heading = {
    sign = false,
    icons = {},
  },
  checkbox = {
    enabled = false,
  },
}
```

```lua
{
  "MeanderingProgrammer/render-markdown.nvim",
  opts = {
    code = {
      sign = false,
      width = "block",
      right_pad = 1,
    },
    heading = {
      sign = false,
      icons = {},
    },
    checkbox = {
      enabled = false,
    },
  },
  ft = { "markdown", "norg", "rmd", "org", "codecompanion" },
  config = function(_, opts)
    require("render-markdown").setup(opts)
    Snacks.toggle({
      name = "Render Markdown",
      get = require("render-markdown").get,
      set = require("render-markdown").set,
    }):map("<leader>um")
  end,
}
```

--------------------------------

### Configure nvim-lint for Elixir

Source: <https://www.lazyvim.org/extras/lang/elixir>

Sets up the nvim-lint plugin to use Credo for Elixir files. It includes a conditional check to ensure the .credo.exs configuration file exists before running the linter.

```lua
opts = function(_, opts)  
  opts.linters_by_ft = {  
    elixir = { "credo" },  
  }  
  
  opts.linters = {  
    credo = {  
      condition = function(ctx)  
        return vim.fs.find({ ".credo.exs" }, { path = ctx.filename, upward = true })[1]  
      end,  
    },  
  }  
end
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = function(_, opts)
    opts.linters_by_ft = {
      elixir = { "credo" },
    }

    opts.linters = {
      credo = {
        condition = function(ctx)
          return vim.fs.find({ ".credo.exs" }, { path = ctx.filename, upward = true })[1]
        end,
      },
    }
  end,
}
```

--------------------------------

### Configure conjure for Clojure REPL

Source: <https://www.lazyvim.org/extras/lang/clojure>

This snippet sets up the conjure plugin for interacting with Clojure REPLs. It includes configurations for log buffer handling, diagnostics, and custom key mappings for navigation and documentation.

```lua
opts = {}
```

```lua
{
  "Olical/conjure",
  event = "LazyFile",
  config = function(_, _)
    require("conjure.main").main()
  end,
  init = function()
    -- print color codes if baleia.nvim is available
    local colorize = require("lazyvim.util").has("baleia.nvim")

    if colorize then
      vim.g["conjure#log#strip_ansi_escape_sequences_line_limit"] = 0
    else
      vim.g["conjure#log#strip_ansi_escape_sequences_line_limit"] = 1
    end

    -- disable diagnostics in log buffer and colorize it
    vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
      pattern = "conjure-log-*",
      callback = function()
        local buffer = vim.api.nvim_get_current_buf()
        vim.diagnostic.enable(false, { bufnr = buffer })

        if colorize and vim.g.conjure_baleia then
          vim.g.conjure_baleia.automatically(buffer)
        end

        vim.keymap.set(
          { "n", "x" },
          "[c",
          "<CMD>call search('^; -\+$', 'bw')<CR>",
          { silent = true, buffer = true, desc = "Jumps to the begining of previous evaluation output." }
        )
        vim.keymap.set(
          { "n", "x" },
          "]c",
          "<CMD>call search('^; -\+$', 'w')<CR>",
          { silent = true, buffer = true, desc = "Jumps to the begining of next evaluation output." }
        )
      end,
    })

    -- prefer LSP for jump-to-definition and symbol-doc, and use conjure
    -- alternatives with <localleader>K and <localleader>gd
    vim.g["conjure#mapping#doc_word"] = "K"
    vim.g["conjure#mapping#def_word"] = "gd"
  end,
}
```

--------------------------------

### Configure neotest for R

Source: <https://www.lazyvim.org/extras/lang/r>

Registers the neotest-testthat adapter within the neotest plugin.

```lua
opts = {  
  adapters = {  
    ["neotest-testthat"] = {},  
  },  
}  
```

```lua
{  
  "nvim-neotest/neotest",  
  optional = true,  
  dependencies = {  
    "shunsambongi/neotest-testthat",  
  },  
  opts = {  
    adapters = {  
      ["neotest-testthat"] = {},  
    },  
  },  
}  
```

--------------------------------

### Configure neotest-haskell for Haskell Testing

Source: <https://www.lazyvim.org/extras/lang/haskell>

Integrates neotest-haskell for running Haskell tests directly from Neovim. This plugin allows for efficient test execution and discovery.

```lua
opts = nil
```

```lua
{ "mrcjkb/neotest-haskell" }
```

--------------------------------

### Configure conform.nvim Formatting Options

Source: <https://www.lazyvim.org/plugins/formatting>

This Lua code defines the configuration options for conform.nvim, including default formatting parameters, filetype-specific formatter assignments, and custom formatter definitions. It also includes a check to prevent direct overriding of the plugin's configuration.

```lua
opts = function()  
  local plugin = require("lazy.core.config").plugins["conform.nvim"]  
  if plugin.config ~= M.setup then  
    LazyVim.error({"Don't set `plugin.config` for `conform.nvim`.\n",  
      "This will break **LazyVim** formatting.\n",  
      "Please refer to the docs at https://www.lazyvim.org/plugins/formatting"  
    }, { title = "LazyVim" })  
  end  
  ---@type conform.setupOpts  
  local opts = {  
    default_format_opts = {  
      timeout_ms = 3000,  
      async = false, -- not recommended to change  
      quiet = false, -- not recommended to change  
      lsp_format = "fallback", -- not recommended to change  
    },  
    formatters_by_ft = {  
      lua = { "stylua" },  
      fish = { "fish_indent" },  
      sh = { "shfmt" },  
    },  
    -- The options you set here will be merged with the builtin formatters.  
    -- You can also define any custom formatters here.  
    ---@type table<string, conform.FormatterConfigOverride|fun(bufnr: integer): nil|conform.FormatterConfigOverride>  
    formatters = {  
      injected = { options = { ignore_errors = true } },  
      -- # Example of using dprint only when a dprint.json file is present  
      -- dprint = {  
      --   condition = function(ctx)  
      --     return vim.fs.find({ "dprint.json" }, { path = ctx.filename, upward = true })[1]  
      --   end,  
      -- },  
      --  
      -- # Example of using shfmt with extra args  
      -- shfmt = {  
      --   prepend_args = { "-i", "2", "-ci" },  
      -- },  
    },  
  }  
  return opts  
end  

```

--------------------------------

### Configure nvim-treesitter

Source: <https://www.lazyvim.org/extras/editor/refactoring>

Configuration and specification for the nvim-treesitter dependency.

```lua
opts = nil
"nvim-treesitter/nvim-treesitter"
```

--------------------------------

### Configure nvim-lint for Twig

Source: <https://www.lazyvim.org/extras/lang/twig>

Sets up nvim-lint to use twigcs for linting Twig files.

```lua
opts = {
  linters_by_ft = {
    twig = { "twigcs" },
  },
}
```

```lua
{
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      twig = { "twigcs" },
    },
  },
}
```
