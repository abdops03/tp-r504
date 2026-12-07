#!/bin/bash

# ------------------------------------------------
# Script : rech.sh
# But    : rechercher les vulnérabilités avec Debsecan
# ------------------------------------------------

# Fichier dans lequel on sauvegarde le résultat
LOG="/var/log/debsecan.log"

# Date et heure de l'analyse
echo "========================================" >> "$LOG"
echo "Analyse du $(date)" >> "$LOG"
echo "========================================" >> "$LOG"

# Lancer Debsecan et sauvegarder le résultat
debsecan --suite trixie --format detail >> "$LOG"

echo "" >> "$LOG"
