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
      "--function-arg-placeholders",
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

  local enabled = require("core.state").get("lsp_autostart", true) == true
  mason.setup({
    ensure_installed = { "lua_ls" },
    automatic_enable = enabled,
  })
  if enabled then
    for _, name in ipairs({ "clangd", "ols" }) do
      if vim.fn.executable(name) == 1 then vim.lsp.enable(name) end
    end
  end
end

return M
