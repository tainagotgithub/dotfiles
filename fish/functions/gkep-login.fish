function gke-login --description 'Configura o kubectl para o cluster GKE selecionado'
    set -l cluster (gcloud container clusters list --format="value(name)" | fzf --prompt="Selecione o Cluster GKE: ")

    if test -z "$cluster"
        return
    end

    # Busca a zona/região específica desse cluster selecionado
    set -l zone (gcloud container clusters list --filter="name:$cluster" --format="value(location)")

    set_color blue
    echo "Autenticando no cluster $cluster ($zone)..."
    set_color normal

    gcloud container clusters get-credentials "$cluster" --zone "$zone"
end
