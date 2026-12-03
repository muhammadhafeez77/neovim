return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "json", "python", "javascript", "query", "typescript", "tsx",
        "php", "yaml", "html", "css", "markdown", "markdown_inline",
        "bash", "lua", "vim", "vimdoc", "c", "dockerfile",
        "gitignore", "astro", "cpp",
      }

      -- Install parsers on the new main branch
      require("nvim-treesitter").install(parsers)

      -- Enable Neovim's built-in Treesitter highlighting for these filetypes
      vim.api.nvim_create_autocmd("FileType", {
        pattern = parsers,
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = {
          lookahead = true,
        },
      })

      vim.keymap.set({ "x", "o" }, "af", function()
        require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
      end)
      vim.keymap.set({ "x", "o" }, "if", function()
        require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
      end)
    end,
  },
}

