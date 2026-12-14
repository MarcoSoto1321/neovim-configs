return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- main no admite carga diferida
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "apex", "soql", "sosl", "python", "java", "javascript", "html", "css",
      "bash", "yaml", "json", "markdown", "markdown_inline", "lua", "vim", "vimdoc",
    })

    -- usar el parser de bash para zsh
    vim.treesitter.language.register("bash", "zsh")

    -- el resaltado y la indentación se activan a mano
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })

    -- selección incremental con la función incluida en Neovim
    vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Seleccionar nodo" })
    vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Ampliar selección" })
    vim.keymap.set("x", "<BS>", "in", { remap = true, desc = "Reducir selección" })
  end,
}
