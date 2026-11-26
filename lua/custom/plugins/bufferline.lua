local function gh(repo) return 'https://github.com/' .. repo end

-- Add buffer tabs, similar to GUI IDEs.
vim.pack.add { gh 'akinsho/bufferline.nvim' }

local function smart_bdelete(bufnum)
  -- Find other listed buffers to switch to
  local other_bufs = vim.tbl_filter(function(b) return vim.bo[b].buflisted and b ~= bufnum end, vim.api.nvim_list_bufs())

  -- Replace the buffer in every window currently displaying it
  for _, win in ipairs(vim.fn.win_findbuf(bufnum)) do
    if #other_bufs > 0 then
      vim.api.nvim_win_set_buf(win, other_bufs[#other_bufs])
    else
      vim.api.nvim_win_call(win, function() vim.cmd 'enew' end)
    end
  end

  vim.cmd('bdelete ' .. bufnum)
end

require('bufferline').setup {
  options = {
    mode = 'buffers',
    themable = true,
    offsets = {
      {
        filetype = 'neo-tree',
        text = '',
        separator = true,
        text_align = 'left',
      },
    },
    diagnostics = 'nvim_lsp',
    separator_style = { '', '' },
    modified_icon = '●',
    close_command = smart_bdelete,
    right_mouse_command = smart_bdelete,
  },
}
-- vim: ts=2 sts=2 sw=2 et
