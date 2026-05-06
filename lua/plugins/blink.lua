return { -- override blink.cmp plugin
  "saghen/blink.cmp",
  opts = {
    sources = {
      providers = {
        path = { score_offset = 3 },
        lsp = { score_offset = 0 },
        snippets = { score_offset = -1 },
        buffer = { score_offset = -3 },
        buffer = {
          -- each provider can be customized with their `opts`
          opts = {
            get_bufnrs = function() return vim.api.nvim_list_bufs() end,
          },
        },
      },
    },
  },
}
