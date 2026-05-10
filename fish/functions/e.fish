function e --description 'Abre o e1s com validação de profile'
    if test -z "$AWS_PROFILE"
        set_color red
        echo "Error: Run 'awsp' first."
        set_color normal
        return 1
    end

    # Garante que a região do prompt é a que o e1s vai usar
    set -gx AWS_DEFAULT_REGION $AWS_REGION

    # Abre o e1s
    e1s
end
