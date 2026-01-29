#!/bin/bash
VMS=("192.168.1.202" "192.168.1.203")

for ip in "${VMS[@]}"; do
    echo "--- Revisando $ip ---"
    # -o ConnectTimeout evita que el script se cuelgue si una VM está caída
    ssh -o ConnectTimeout=2 dbre_admin@$ip << 'EOF'
        echo -n "Postgres: " && (command -v psql >/dev/null && echo "INSTALADO" || echo "NO")
        echo -n "Tmux:     " && (command -v tmux >/dev/null && echo "INSTALADO" || echo "NO")
        echo -n "Updates:  " && (/usr/lib/update-notifier/apt-check --human-readable | head -n 1)
EOF
done
