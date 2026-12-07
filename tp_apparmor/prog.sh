#!/bin/bash

# ------------------------------------------------
# Script : prog.sh
# But    : programmer rech.sh tous les jours à 02h30
# ------------------------------------------------

# Ajouter une tâche cron
(crontab -l 2>/dev/null; echo "30 2 * * * /mnt/c/Users/HP/tp-r504/tp_apparmor/rech.sh") | crontab -
