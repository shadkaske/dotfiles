return {
  {
    "mrjones2014/smart-splits.nvim",
    lazy = false,
    opts = {},
    config = function(_, opts)
      -- smart-splits runs `herdr pane ...` on every Ctrl-h/j/k/l and waits on
      -- it with no timeout; a stalled call would freeze nvim. Give up after 1 s
      -- (vim.system kills the command and returns code 124).
      local utils = require("smart-splits.utils")
      local system = utils.system
      utils.system = function(cmd, callback)
        if callback then
          return system(cmd, callback)
        end
        local r = vim.system(cmd, { text = true }):wait(1000)
        return r.code == 0 and (r.stdout or "") or (r.stderr or ""), r.code
      end
      require("smart-splits").setup(opts)
    end,
  },
}
