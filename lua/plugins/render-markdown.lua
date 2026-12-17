-- render-markdown.nvim — renders markdown inside the buffer (headings, tables,
-- code blocks, checkboxes, links) instead of in a separate preview. Reports and
-- docs opened from agent links land in nvim, so this is where they get read.
--
-- Rendering is live in normal mode; the line under the cursor shows its raw
-- text, and insert mode shows everything raw, so editing is unaffected.
--
-- Wide tables: the plugin only renders while the window is not scrolled
-- sideways (leftcol == 0), so `:set nowrap` plus a horizontal scroll drops back
-- to raw text. A table wider than the window wraps and is left unrendered;
-- widen the pane to read those.
--
-- The markdown and markdown_inline parsers it needs are installed by
-- lua/plugins/treesitter.lua.
return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
      'nvim-tree/nvim-web-devicons', -- language icons above code blocks
    },
    ft = { 'markdown' },
    cmd = 'RenderMarkdown',
    opts = {},
    keys = {
      {
        '<leader>m',
        '<cmd>RenderMarkdown buf_toggle<cr>',
        ft = 'markdown',
        desc = 'toggle markdown rendering (this buffer)',
      },
    },
  },
}
