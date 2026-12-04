#!/bin/bash

# Variables de base
SUITE=$(lsb_release -cs)
LOG_FILE="$HOME/rapport_cve.log"
DATE=$(date "")

# Comptage des CVE à mettre à jour 
NB_CVE=$(debsecan --suite "$SUITE" --only-fixed | wc -l)

# Écriture dans le fichier de log
echo "[$DATE] Nombre de failles corrigibles : $NB_CVE" >> "$LOG_FILE"

