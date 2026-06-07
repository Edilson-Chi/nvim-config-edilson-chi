return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    { 'j-hui/fidget.nvim', opts = {} },
  },

  config = function()
    require('mason').setup()

    require('mason-lspconfig').setup({
      ensure_installed = {
        'lua_ls',
        'html',
        'intelephense',
        'tailwindcss',
      },
    })

    local capabilities = vim.lsp.protocol.make_client_capabilities()

    local ok, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
    if ok then
      capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
    end

    vim.lsp.config('lua_ls', {
      capabilities = capabilities,
      settings = {
        Lua = {
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
        },
      },
    })

    vim.lsp.config('html', {
      capabilities = capabilities,
      filetypes = { 'html', 'blade' },
    })


    vim.lsp.config('tailwindcss', {
      capabilities = capabilities,
      filetypes = {
        'html',
        'css',
        'javascript',
        'typescript',
        'javascriptreact',
        'typescriptreact',
        'vue',
        'svelte',
        'blade',
        'php',
      },
    })

    vim.lsp.config('intelephense', {
      capabilities = capabilities,
      filetypes = { 'php', 'blade' },
    })

    vim.lsp.enable({
      'lua_ls',
      'html',
      'intelephense',
      'tailwindcss',
    })

    vim.diagnostic.config({
      signs = true,
      underline = true,
      virtual_text = true,
      severity_sort = true,
    })

    vim.opt.signcolumn = 'yes'

    vim.fn.sign_define('DiagnosticSignError', { text = 'E', texthl = 'DiagnosticSignError' })
    vim.fn.sign_define('DiagnosticSignWarn', { text = 'W', texthl = 'DiagnosticSignWarn' })
    vim.fn.sign_define('DiagnosticSignInfo', { text = 'I', texthl = 'DiagnosticSignInfo' })
    vim.fn.sign_define('DiagnosticSignHint', { text = 'H', texthl = 'DiagnosticSignHint' })
  end,
}
