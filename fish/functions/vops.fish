function vops --description 'Mostra o guia de atalhos do Neovim/LazyVim'
    set_color cyan --bold
    echo "  hey "
    set_color normal

    printf '  --- FILES & SEARCH (<leader> = Space) ---
  <leader>f f : Search files by name
  <leader>s g : Live Grep (Search text in project)
  <leader>e   : Open/Close file tree (Neo-tree)
  <leader>f r : Recent files

  --- EDITING & MANIPULATION ---
  :%s/old/new/g : Replace all (Global)
  CTRL+V -> I   : Comment multiple lines (Block mode)
  /text         : Find text (n = next, N = prev)
  gc c          : Comment/Uncomment current line

  --- OPS TOOLS ---
  <leader>gg  : LazyGit (Floating window)
  <leader>ok  : K9s (Floating window)
  <leader>oe  : Ecscope (Floating window)
  <leader>ft  : Floating terminal (Quick commands)
  <leader>oh  : Edit Ops Help (Direct access)

  --- CODING & INFRA ---
  <leader>ca  : Code Actions (Fix YAML/Terraform errors)
  [d / ]d     : Jump to Previous / Next error
  K           : Hover (Show resource/Docker documentation)

  --- WINDOWS & BUFFERS ---
  <leader>bd  : Close current file (Buffer delete)
  <leader>bb  : List open files (Buffers)
  CTRL + hjkl : Navigate between split windows' | bat --style=plain --language=help
end
