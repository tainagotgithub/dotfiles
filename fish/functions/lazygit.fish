function lghelp
    echo -e (set_color yellow)"--- LAZYGIT ---"(set_color normal)
    echo -e (set_color blue)"Navegação:"(set_color normal)
    echo "  1-5       : Pular entre painéis (Status, Files, Branches, etc)"
    echo "  j / k     : Subir / Descer"
    echo "  Enter     : Focar/Explorar painel ou arquivo"
    echo "  Esc / q   : Voltar ou Sair"
    echo ""
    echo -e (set_color blue)"Ações de Arquivo:"(set_color normal)
    echo "  Espaço    : Stage / Unstage"
    echo "  a         : Stage All (todos)"
    echo "  c         : Commit"
    echo "  A         : Amend (corrige último commit)"
    echo "  e         : Editar arquivo no seu editor"
    echo ""
    echo -e (set_color blue)"Sync & Branches:"(set_color normal)
    echo "  p / P     : Pull / Push"
    echo "  n         : Nova Branch"
    echo "  m         : Menu de Merge"
    echo "  x         : MENU DE AJUDA COMPLETO (Contextual)"
    echo ""
    echo -e (set_color magenta)"atalho customizado:"(set_color normal)
    echo "  lgup      : Push --set-upstream origin [branch-atual]"
end
