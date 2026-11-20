return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        -- Core / repo tooling
        "lua", "vim", "vimdoc", "query",
        "python", "markdown", "markdown_inline",
        "yaml", "toml", "json", "jsonc",
        "bash", "dockerfile", "make", "cmake",
        "gitcommit", "gitignore", "git_config", "diff", "regex",
        -- Web (SvelteKit / TypeScript)
        "typescript", "tsx", "javascript", "jsx",
        "svelte", "html", "css", "scss",
        -- Systems (Rust, Go, C/C++, Swift)
        "rust", "c", "cpp", "go", "zig", "objc", "swift",
      },
      highlight = { enable = true },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<CR>",
          node_incremental = "<CR>",
          node_decremental = "<BS>",
          scope_incremental = "<S-CR>",
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      max_lines = 3,
    },
  },
}
