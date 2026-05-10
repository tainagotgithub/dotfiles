function gen-help --description 'Mostra o sumário de todos os guias de ajuda disponíveis'
    set_color cyan --bold
    echo "  ÍNDICE DE GUIAS DE AJUDA "
    set_color normal

    printf '    --- GIT PRO (Comando: githelp) ---
    Atalhos Git, workflows, visualização (gtree, gcompact).
    Fluxos de update (gup), criação de branch (gnew) e stash/backup (gsave, gundo).

    --- INFRA & TERMINAL (Comando: ops) ---
    AWS (awsp, ecs-in, ec2-in, secrets).
    Kubernetes (gkep, k9s).
    Buscas e Navegação (frg, fzf).
    Atalhos do Ghostty (Splits, abas).

    --- NEOVIM / LAZYVIM (Comando: vops) ---
    Buscas no projeto e arquivos (<leader>ff, <leader>sg).
    Edição, substituição e comentários.
    Ferramentas integradas (LazyGit, K9s no Neovim).

    --- FULLSTACK ELITE (Comando: fullstack_ops) ---
    Rede & Infra (mole, dstp, dyff).
    Performance & Dados (bt, dive, jless).
    Automação e Visualização (make, eza, tree, forgit).
    
    > Dica: Digite o comando correspondente no terminal para ver seus detalhes.' | bat --style=plain --language=help
end