function clearcache-aws --description "Limpa o cache das funções AWS da Fish"
    set -l cache_dir "$HOME/.cache/fish_aws_cache"

    if test -d "$cache_dir"
        rm -rf "$cache_dir"
        set_color green
        echo "Cache AWS limpo com sucesso."
        set_color normal
    else
        set_color yellow
        echo "Nenhum cache AWS encontrado para limpar."
        set_color normal
    end
end
