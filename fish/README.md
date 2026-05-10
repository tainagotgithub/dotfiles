# My Fish Shell Configuration

This repository contains my personal configuration for the [Fish shell](https://fishshell.com/). It's designed for productivity and a pleasant command-line experience, with a focus on tools like AWS, Kubernetes, Git, and various development environments.

## Features

*   **Modern Prompt:** Uses [Tide](https://github.com/IlanCosman/tide), a fast, beautiful, and feature-rich prompt.
*   **Fuzzy Finding:** Deep integration with [fzf](https://github.com/junegunn/fzf) for history, files, directories, and more.
*   **Intelligent History:** Enhanced shell history with [McFly](https://github.com/cantino/mcfly).
*   **Directory Navigation:** Smarter `cd` with [zoxide](https://github.com/ajeetds/zoxide).
*   **Version Management:** `nvm` and `pyenv` integration for managing Node.js and Python versions.
*   **Custom Aliases:** A rich set of aliases for common commands like `git`, `ls` (with `eza`), `cat` (with `bat`), and more.
*   **Custom Functions:** Helper functions for AWS, Kubernetes, and other tools.
*   **Vi Keybindings:** Vi mode for command-line editing.
*   **Cloud Integration:** Configuration for Google Cloud SDK and a custom startup banner displaying AWS and Kubernetes context.

## Installation

To use this configuration, you'll need to have Fish shell installed. Then, you can either clone this repository and symlink the files to your `~/.config/fish/` directory, or copy the files directly.

You will also need to install the plugins listed in the `fish_plugins` file. This can be done with [Fisher](https://github.com/jorgebucaran/fisher), the plugin manager used in this configuration.

```fish
# Install fisher
curl -sL https://git.io/fisher | source && fisher install jorgebucaran/fisher

# Install plugins from fish_plugins
fisher install
```

## Plugins Used

This configuration uses the following plugins, managed by [Fisher](https://github.com/jorgebucaran/fisher):

*   [jorgebucaran/fisher](https://github.com/jorgebucaran/fisher): A plugin manager for Fish.
*   [patrickf1/fzf.fish](https://github.com/patrickf1/fzf.fish): For fzf integration.
*   [ilancosman/tide@v6](https://github.com/IlanCosman/tide): The Tide prompt.
*   [jorgebucaran/nvm.fish](https://github.com/jorgebucaran/nvm.fish): Node Version Manager wrapper for Fish.

## Aliases and Functions

This configuration includes a variety of aliases and functions to speed up your workflow.

### General Aliases

*   `python="python3"`
*   `pip="pip3"`
*   `lg="lazygit"`
*   `grep="rg"`
*   `cd="z"`
*   `n="nvim"`
*   `ls="eza --icons --group-directories-first"`
*   `ll="eza -lh --icons --group-directories-first --git"`
*   `la="eza -lah --icons --group-directories-first --git"`
*   `cat="bat --paging=never"`
*   `myip="curl -s https://ifconfig.me; and echo"`
*   `ports="netstat -tulanp"`
*   `fconf="nvim ~/.config/fish/config.fish"`
*   `fload="source ~/.config/fish/config.fish"`

### Git Aliases

*   `gs="git status"`
*   `gp="git push"`
*   `gc="git commit -m"`

### Custom Functions

The `functions/` directory contains various custom functions, including helpers for:

*   AWS:
    *   `awsp`: A powerful function to interactively switch between AWS profiles and regions using `fzf`.
        *   **How to Use:**
            *   To switch AWS profiles, simply run `awsp`. A fuzzy finder will appear with a list of all profiles from your `~/.aws/config`. Select one and press Enter.
            *   To switch the AWS region for your *current* profile, run `awsp region`. A list of common regions will appear for you to select.
        *   **How it Works:** The function checks if the first argument is `region`. If so, it displays a predefined list of regions in `fzf`. Otherwise, it runs `aws configure list-profiles` and pipes the output to `fzf`. Upon selection, it sets the `AWS_PROFILE`, `AWS_REGION`, and `AWS_DEFAULT_REGION` environment variables accordingly.

    *   `ec2-in`: Lists EC2 instances and connects to them via AWS Systems Manager (SSM).
        *   **How to Use:** Run `ec2-in`. An interactive list of your EC2 instances will appear. You can type to filter the list. Select an instance with the arrow keys and press Enter to connect.
        *   **How it Works:** The function uses `aws ec2 describe-instances` to get a list of your instances, formatting the output with a JMESPath query to show the Name tag, Instance ID, Private IP, and State. This list is piped to `fzf` for interactive selection. Once you select an instance, the script extracts the Instance ID and uses `aws ssm start-session` to establish a secure connection.

    *   `ecs-in`: Provides an interactive shell session in a running ECS container.
        *   **How to Use:** Run `ecs-in`. You will be prompted to select an ECS cluster, then an ECS service from a list. The script will automatically find a running task and connect you to its primary container.
        *   **How it Works:** This function is a chain of AWS CLI commands. It first calls `aws ecs list-clusters`, pipes the result to `fzf`, then uses your selection to call `aws ecs list-services`. It repeats this for `aws ecs list-tasks` to find a running task in the service. Finally, it uses `aws ecs execute-command` to start an interactive `/bin/sh` session inside the container.

    *   `ecs-logs`: A utility to view recent logs from an ECS service.
        *   **How to Use:** Run `ecs-logs`. Like `ecs-in`, it will prompt you to select a cluster and then a service. It will then display the most recent logs from that service.
        *   **How it Works:** After you select a cluster and service, the function finds the associated task definition using `aws ecs describe-services`. From the task definition, it extracts the CloudWatch log group name. It then finds the most recent log stream in that group and fetches the last 100 log events using `aws logs get-log-events`, displaying the output with `bat` for syntax highlighting and readability.

    *   `aws-clear`: (Function details not yet retrieved, but it's likely for clearing AWS credentials/environment variables.)
*   Kubernetes (`k8s`, `gkep-login`, `gkep`)
*   fzf integrations

## Prompt (Tide)

The prompt is configured using [Tide](https://github.com/IlanCosman/tide). The right side of the prompt is configured to display:

*   Command status
*   Command duration
*   Shell context
*   Background jobs
*   Terraform workspace
*   AWS profile
*   Custom Kubernetes context

## Keybindings

*   **Vi Mode:** The configuration enables Fish's native vi keybindings.
*   `Ctrl+V`: In insert mode, this will open the current command buffer in your `$EDITOR`.
