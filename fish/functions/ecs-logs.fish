function ecs-logs --description 'Visualiza logs recentes de um serviço ECS via CloudWatch'
    if test -z "$AWS_PROFILE"
        set_color red
        echo "Error: Run 'awsp' first."
        set_color normal
        return 1
    end

    set -l cluster (aws ecs list-clusters --query 'clusterArns[*]' --output text | string replace -a \t \n | awk -F'/' '{print $NF}' | fzf --header "Select Cluster")
    test -z "$cluster"; and return

    set -l service (aws ecs list-services --cluster "$cluster" --query 'serviceArns[*]' --output text | string replace -a \t \n | awk -F'/' '{print $NF}' | fzf --header "Select Service")
    test -z "$service"; and return

    echo "Fetching log group and latest stream..."
    set -l task_definition (aws ecs describe-services --cluster "$cluster" --services "$service" --query 'services[0].taskDefinition' --output text)
    set -l log_group (aws ecs describe-task-definition --task-definition "$task_definition" --query 'taskDefinition.containerDefinitions[0].logConfiguration.options."awslogs-group"' --output text)

    if test -z "$log_group" -o "$log_group" = None
        echo "Error: Could not find log group."
        return 1
    end

    set -l log_stream (aws logs describe-log-streams --log-group-name "$log_group" --order-by LastEventTime --descending --limit 1 --query 'logStreams[0].logStreamName' --output text)

    echo "Reading logs from: $log_stream..."
    aws logs get-log-events --log-group-name "$log_group" --log-stream-name "$log_stream" --limit 100 --query 'events[*].[message]' --output text | bat -l log --color=always
end
