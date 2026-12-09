#!/bin/bash
# rech.sh - recherche de CVE avec debsecan (usage : ./rech.sh [seuil])

SEUIL=${1:-4000}
DIR=/var/log/rech-cve
FICHIER="$DIR/$(date +%F).txt"
mkdir -p "$DIR"

debsecan --suite "$(lsb_release -cs)" > "$FICHIER"      # historique : 1 fichier par jour

NB=$(wc -l < "$FICHIER")
HIGH=$(grep -c 'high urgency' "$FICHIER")
MSG="$(date '+%F %H:%M') : $NB CVE ($HIGH high), seuil $SEUIL"
echo "$MSG" >> "$DIR/resume.log"

# alerte par mail si le seuil est dépassé
if [ "$NB" -gt "$SEUIL" ]; then
    echo "ALERTE : $MSG" >> "$DIR/resume.log"
    echo "$MSG" | mail -s "ALERTE CVE" root 2>/dev/null
fi
