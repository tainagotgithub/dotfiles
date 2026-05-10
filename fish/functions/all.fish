function fullstack_ops
    set -l c_white (set_color brwhite)
    set -l c_off (set_color normal)
    set -l c_yell (set_color bryellow)
    set -l c_blue (set_color brblue)
    set -l c_red (set_color brred)
    set -l c_green (set_color brgreen)
    set -l c_mag (set_color brmagenta)
    set -l c_cyan (set_color brcyan)

    echo $c_white"┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓"
    echo "┃  󰘳  OPERATOR MAP: DIRECT EXECUTION                                 ┃"
    echo "┡━━━━━━━━━━━━┳━━━━━━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┩"
    echo "│ "$c_yell"󰅟 AWS/AUTH"$c_off"  ┃ "$c_white"taws login --profile"$c_off"   ┃ Refresh de Session Token       │"
    echo "│            ┃ "$c_white"taws env <profile>"$c_off"        ┃ Export Profile p/ Shell Atual  │"
    echo "│            ┃ "$c_white"claws tail -f --follow"$c_off"  ┃ Stream de CloudWatch (Live)    │"
    echo "├────────────╂──────────────────────────╂────────────────────────────────┤"
    echo "│ "$c_blue"󱃾 INFRA/K8S"$c_off" ┃ "$c_white"k9s --readonly"$c_off"          ┃ Dash (Seguro p/ visualização)  │"
    echo "│            ┃ "$c_white"dyff between srv local"$c_off" ┃ Comparar YAML (Apply Dry-run)  │"
    echo "│            ┃ "$c_white"mole -local 80:80..."$c_off"    ┃ Bridge SSH (Port Forward)      │"
    echo "├────────────╂──────────────────────────╂────────────────────────────────┤"
    echo "│ "$c_red"󰒍 NETWORK"$c_off"   ┃ "$c_white"dstp <domain>"$c_off"           ┃ Check DNS/Ping/CURL Hop        │"
    echo "│            ┃ "$c_white"tcptraceroute <h> <p>"$c_off"   ┃ Bypass ICMP (Check Firewall)   │"
    echo "│            ┃ "$c_white"cidr <range>"$c_off"             ┃ IP Plan (Host/Mask/Broadcast)  │"
    echo "├────────────╂──────────────────────────╂────────────────────────────────┤"
    echo "│ "$c_green"󰆼 STORAGE/DB"$c_off" ┃ "$c_white"bt -p"$c_off"                   ┃ Top interativo (Bottom)        │"
    echo "│            ┃ "$c_white"duf --avail --all"$c_off"       ┃ Espaço real em disco           │"
    echo "│            ┃ "$c_white"dolphie / harlequin"$c_off"      ┃ Debug SQL (Active Queries)     │"
    echo "│            ┃ "$c_white"dive <image>"$c_off"            ┃ Inspect Layers (Container)     │"
    echo "├────────────╂──────────────────────────╂────────────────────────────────┤"
    echo "│ "$c_mag"󱁤 AUTOMATE"$c_off"  ┃ "$c_white"make <target>"$c_off"            ┃ Run Makefile Routine          │"
    echo "│            ┃ "$c_white"shfmt -i 2 -w"$c_off"      ┃ Fix Shell Indent (Write)       │"
    echo "│            ┃ "$c_white"chmod-cli"$c_off"               ┃ Calc Octal Mode               │"
    echo "├────────────╂──────────────────────────╂────────────────────────────────┤"
    echo "│ "$c_cyan"󰈙 DEV FLOW"$c_off"  ┃ "$c_white"forgit log / diff"$c_off"      ┃ Git FZF (Interactive Search)   │"
    echo "│            ┃ "$c_white"jless < file.json"$c_off"       ┃ Deep-dive JSON Data           │"
    echo "│            ┃ "$c_white"atac"$c_off"                    ┃ REST Test (Postman TUI)        │"
    echo "│            ┃ "$c_white"eza -la --git"$c_off"       ┃ File Tree + Git Status         │"
    echo "└────────────╂──────────────────────────╂────────────────────────────────┘"
end
