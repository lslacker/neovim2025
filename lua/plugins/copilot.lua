return {
  {
    'CopilotC-Nvim/CopilotChat.nvim',
    dependencies = {
      { 'nvim-lua/plenary.nvim', branch = 'master' }, -- for curl, log and async functions
      { 'github/copilot.vim' },
    },
    build = 'make tiktoken',
    opts = {
      -- See Configuration section for options
      prompts = {
        Rename = {
          prompt = 'Please rename the variable correcly in given selection based on context',
          selection = function(source)
            local select = require 'CopilotChat.select'
            return select.visual(source)
          end,
        },
      },
    },
    -- See Commands section for default commands if you want to lazy load on them
    keys = {
      { '<leader>zc', ':CopilotChat<cr>', mode = 'n', desc = 'Copilot Chat' },
      { '<leader>ze', ':CopilotChatExplain<cr>', mode = 'v', desc = 'Explain Code' },
      { '<leader>zr', ':CopilotChatReview<cr>', desc = 'Review code' },
      { '<leader>zf', ':CopilotChatFix<cr>', mode = 'v', desc = 'Fix Code Issues' },
      { '<leader>zo', ':CopilotChatOptimize<cr>', mode = 'v', desc = 'Optimize Code' },
      { '<leader>zd', ':CopilotChatDocs<cr>', mode = 'v', desc = 'Generate Docs' },
      { '<leader>zt', ':CopilotChatTests<cr>', mode = 'v', desc = 'Generate Tests' },
      { '<leader>zm', ':CopilotChatCommit<cr>', mode = 'n', desc = 'Generate Commit Message' },
      { '<leader>zs', ':CopilotChatCommit<cr>', mode = 'v', desc = 'Generate Commit Message For Selection' },
    },
  },
}
