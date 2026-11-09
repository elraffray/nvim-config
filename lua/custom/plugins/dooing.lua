vim.pack.add { 'https://github.com/atiladefreitas/dooing' }

require('dooing').setup {
  ui = {
    style = 'modern',
  },
  window = {
    dimensions = function()
      return {
        width = math.max(40, math.floor(vim.o.columns * 0.4)),
        height = math.max(10, math.floor(vim.o.lines * 0.6)),
      }
    end,
  },
}
