# --- VISUALIZAÇÃO E LOGS (Árvores Complexas) ---

# gtree: A "Capela Sistina" dos logs. Mostra merges, refs e datas relativas.
abbr -a gtree "git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(bold yellow)%d%C(reset)%n''          %C(white)%s%C(reset) %C(dim white)- %an%C(reset)' --all"

# gcompact: Para uma visão rápida de quem trabalhou no quê recentemente
abbr -a gcompact "git log --pretty=format:'%C(yellow)%h%C(reset) %s %C(magenta)%cr%C(reset) %C(cyan)<%an>%C(reset)' --graph"

# gs: Status resumido e limpo
abbr -a gs "git status -sb"

# --- FLUXO DE TRABALHO (Update & Sync) ---

function gup --description "Update inteligente com Rebase e Submódulos"
    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo "Erro: Você não está em um repositório Git."
        return 1
    end

    set -l branch (git branch --show-current)
    echo "Iniciando sincronização da branch: $branch"

    git fetch --all --prune
    echo "Fazendo rebase com origin/$branch..."
    git rebase origin/$branch

    if test -f .gitmodules
        echo "Atualizando submódulos..."
        git submodule update --init --recursive
    end

    echo "✨ Tudo pronto! Abrindo Lazygit para revisão..."
    lazygit
end

# --- LIMPEZA E MANUTENÇÃO ---

function gclean --description "Deleta branches locais que já foram mergeadas na main/master"
    set -l target_branch (git symbolic-ref refs/remotes/origin/HEAD | sed 's@^refs/remotes/origin/@@')
    if test -z "$target_branch"
        set target_branch main # fallback
    end

    echo "Cleaning branches merged into $target_branch..."
    git branch --merged | grep -v "\*" | grep -vE "^(\s*(main|master|develop|dev)\s*)\$" | xargs -n 1 git branch -d
end

# --- UTILITÁRIOS DE SEGURANÇA ---

# gsave: "Taca no cofre" - Stash de tudo (inclusive arquivos novos) com data
function gsave
    set -l date (date '+%Y-%m-%d %H:%M:%S')
    git add -A
    git stash save "Checkpoint Pro: $date"
    echo "Estado atual salvo no stash."
end

# gpop: Recupera o último stash
abbr -a gpop "git stash pop"

# gundo: Para quando você fez um commit e se arrependeu instantaneamente (mantém os arquivos)
abbr -a gundo "git reset --soft HEAD~1"

# --- INTEGRAÇÃO LAZYGIT ---
abbr -a lg lazygit

function gnew --description "Atualiza e cria uma nova branch"
    git pull
    and git checkout -b $argv[1]
end

# brewfix: Destrava o Homebrew (caso o lock trave)
function brewfix --description "Remove locks do Homebrew"
    rm -rf (brew --prefix)/var/homebrew/locks
    echo "Locks do Homebrew removidos."
end

function githelp --description "workflow Git Pro"
    echo (set_color --bold magent)"快速 Git Expert Help (Fish Shell Edition)"(set_color reset)
    echo --------------------------------------------------------

    echo (set_color yellow)"VISUALIZAÇÃO"(set_color reset)
    echo "  gtree      - Árvore completa e colorida (All branches)"
    echo "  gcompact   - Log minimalista com autor e data"
    echo "  gs         - Status resumido e limpo"
    echo ""

    echo (set_color green)"FLUXO DE TRABALHO"(set_color reset)
    echo "  gup        - Sync: Fetch + Prune + Rebase + Submodules"
    echo "  gnew <name>- Pull na branch atual e cria uma nova"
    echo "  gundo      - Desfaz o último commit (mantém os arquivos)"
    echo ""

    echo (set_color cyan)"STORAGE & CLEANUP"(set_color reset)
    echo "  gsave      - Backup de emergência (Stash com timestamp)"
    echo "  gpop       - Recupera o último stash"
    echo "  gclean     - Deleta branches locais já mergeadas"
    echo ""

    echo (set_color blue)"FERRAMENTAS"(set_color reset)
    echo "  lg         - Abre o Lazygit"
    echo "  brewfix    - Destrava o Homebrew (caso o lock trave)"
    echo --------------------------------------------------------
    echo (set_color --dim white)"Dica: Use 'Espaço' após a abreviação para expandir o comando."(set_color reset)
end
