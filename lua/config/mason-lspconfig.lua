local M = {}

function M.setup()
  local mason = require("mason-lspconfig")
  local base = vim.deepcopy(require("config.lspconfig").config)
  base.capabilities = vim.tbl_deep_extend("force", base.capabilities or {},
    require("cmp_nvim_lsp").default_capabilities())
  vim.lsp.config("*", base)

  -- Setup system clangd directly with full inlay hints & placeholder support
  vim.lsp.config("clangd", {
    cmd = {
      "clangd",
      "--background-index",
      "--clang-tidy",
      "--header-insertion=iwyu",
      "--completion-style=detailed",
      "--function-arg-placeholders=true",
      "--fallback-style=llvm",
    },
    initializationOptions = {
      clangdFileStatus = true,
      usePlaceholders = true,
      completeUnimported = true,
      semanticHighlighting = true,
      inlayHints = {
        designators = true,
        enabled = true,
        parameterNames = true,
        deducedTypes = true,
      },
    },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
  })

  vim.lsp.config("lua_ls", {
          settings = {
            Lua = {
              hint = {
                enable = true,
                paramType = true,
                paramName = "All",
                semicolon = "Disable",
                arrayIndex = "Disable",
              },
              diagnostics = {
                globals = { "vim" },
              },
            },
          },
  })
  vim.lsp.config("bashls", {
          cmd = { "bash-language-server", "start" },
          filetypes = { "sh", "bash" },
          settings = {
            bashIde = {
              globPattern = "**/*@(.sh|.inc|.bash|.command)",
            },
          },
  })
  vim.lsp.config("gopls", {
          settings = {
            gopls = {
              analyses = {
                unusedparams = true,
                shadow = true,
              },
              staticcheck = true,
              gofumpt = true,
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
  })
  vim.lsp.config("pyright", {
          settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
              },
            },
          },
  })
  vim.lsp.config("yamlls", {
          settings = {
            yaml = {
              schemaStore = { enable = true },
              schemas = {
                kubernetes = "*.k8s.yaml",
                ["http://json.schemastore.org/github-workflow"] = ".github/workflows/*",
                ["http://json.schemastore.org/github-action"] = ".github/action.{yml,yaml}",
                ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "*docker-compose*.{yml,yaml}",
              },
            },
          },
  })
  vim.lsp.config("jsonls", {
          settings = {
            json = {
              schemas = {
                {
                  fileMatch = { "package.json" },
                  url = "https://json.schemastore.org/package.json",
                },
                {
                  fileMatch = { "tsconfig*.json" },
                  url = "https://json.schemastore.org/tsconfig.json",
                },
              },
            },
          },
  })

  vim.lsp.config("asm_lsp", { filetypes = { "asm", "nasm", "vmasm" } })
  vim.lsp.config("zls", {})
  vim.lsp.config("ols", {})

  local enabled = require("core.state").get("lsp_autostart", true) == true
  local servers = {
    lua_ls = "lua-language-server",
    gopls = "gopls",
    pyright = "pyright-langserver",
    clangd = "clangd",
    bashls = "bash-language-server",
    yamlls = "yaml-language-server",
    jsonls = "vscode-json-language-server",
    zls = "zls",
    ols = "ols",
    asm_lsp = "asm-lsp",
  }
  -- Prefer installed toolchains; only bootstrap servers with their prerequisites.
  -- Zig and Odin servers must match their compiler versions.
  local ensure = {}
  for _, item in ipairs({
    { "lua_ls" },
    { "clangd" },
    { "gopls", "go" },
    { "pyright", "node" },
  }) do
    if vim.fn.executable(servers[item[1]]) ~= 1
      and (not item[2] or vim.fn.executable(item[2]) == 1) then
      ensure[#ensure + 1] = item[1]
    end
  end
  if vim.env.INVERTED_OFFLINE == "1" or not enabled then ensure = {} end
  mason.setup({ ensure_installed = ensure, automatic_enable = enabled })
  if enabled then
    for name, executable in pairs(servers) do
      if vim.fn.executable(executable) == 1 then vim.lsp.enable(name) end
    end
  end
end

return M
