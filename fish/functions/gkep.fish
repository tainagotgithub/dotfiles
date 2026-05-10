function gkep --description 'Alternar projeto atual do GCP via fzf'
    set -l project (gcloud projects list --format="value(projectId)" | fzf --prompt="Selecione o Projeto GCP: ")

    if test -z "$project"
        return
    end

    gcloud config set project "$project"
    set_color cyan
    echo "Projeto definido: $project"
    set_color normal
end
