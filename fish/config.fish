### --- 1. PATHS E VARIÁVEIS GLOBAIS ---
set -g fish_greeting ""

fish_add_path /usr/local/bin
fish_add_path /opt/homebrew/opt/mysql@8.0/bin
fish_add_path $HOME/Library/Python/3.13/bin
fish_add_path $HOME/.antigravity/antigravity/bin
fish_add_path "$HOME/.pyenv/bin"

# API Keys should not be stored in version control
set -gx EDITOR nvim
set -gx PYENV_ROOT "$HOME/.pyenv"

### --- 2. CARGA DE FERRAMENTAS (Só no modo interativo) ---
if status is-interactive
    # Inicializações básicas
    mcfly init fish | source
    pyenv init - | source

    # Google Cloud SDK
    if test -f $HOME/google-cloud-sdk/path.fish.inc
        source $HOME/google-cloud-sdk/path.fish.inc
    end

    # Banner de Status SRE
    echo -e "\033[1;34m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"
    echo -e "aws-profile \033[1;33m$AWS_PROFILE\033[0m"
    echo -e "aws-region \033[1;35m$AWS_REGION\033[0m"
    echo -e "kubernetes \033[1;36m$(kubectl config current-context 2>/dev/null; or echo 'N/A')\033[0m"
    echo -e "\033[1;34m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"

    # Modo VI e Binds
    set -g fish_key_bindings fish_vi_key_bindings
    bind -M insert \cv edit_command_buffer
    bind \cv edit_command_buffer

    # MATAR O "I" DO MODO VI (A função vazia é o jeito mais seguro)
    function fish_mode_prompt
    end
end

### --- 3. ALIASES ---
alias python="python3"
alias pip="pip3"
alias lg="lazygit"
alias grep="rg"
alias cd="z"
alias n="nvim"
alias v="nvim"
alias ls="eza --icons --group-directories-first"
alias ll="eza -lh --icons --group-directories-first --git"
alias la="eza -lah --icons --group-directories-first --git"
alias cat="bat --paging=never"
alias fconf="nvim ~/.config/fish/config.fish"
alias fload="source ~/.config/fish/config.fish"

abbr -a lgup 'git push --set-upstream origin (git branch --show-current)'

# Atalho para abrir o arquivo de config do Lazygit rápido
abbr -a lgconf 'nano ~/.config/lazygit/config.yml'

# FZF Config
set -gx FZF_DEFAULT_COMMAND 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -gx FZF_ALT_C_COMMAND 'fd --type d --strip-cwd-prefix --hidden --exclude .git'
set -gx FZF_CTRL_T_OPTS "--preview 'bat --style=numbers --color=always --line-range :500 {}'"

zoxide init fish | source
starship init fish | source

# Created by `pipx` on 2026-02-18 19:01:48
set PATH $PATH $HOME/.local/bin
