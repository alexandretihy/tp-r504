#!/bin/bash
# prog.sh - programme rech.sh tous les jours à 02h30 (à lancer avec sudo)

SCRIPT=$(readlink -f "$(dirname "$0")/rech.sh")
chmod +x "$SCRIPT"

# on ajoute la ligne cron sans dupliquer si elle existe déjà
( crontab -l 2>/dev/null | grep -v "$SCRIPT" ; echo "30 2 * * * $SCRIPT" ) | crontab -

echo "Programmé :"
crontab -l | grep "$SCRIPT"
