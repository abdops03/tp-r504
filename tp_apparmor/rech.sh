#!/bin/bash

# ==========================================
# Script : rech.sh
# But : lancer Debsecan et garder
#       un fichier différent chaque jour
# ==========================================

# Dossier où seront enregistrés les résultats
DOSSIER="$HOME/historique-debsecan"

# Créer le dossier s'il n'existe pas
mkdir -p "$DOSSIER"

# Récupérer la date du jour
DATE=$(date "+%Y-%m-%d")

# Nom du fichier du jour
FICHIER="$DOSSIER/$DATE.txt"

# Lancer Debsecan
# Le résultat est enregistré dans le fichier du jour
debsecan --suite trixie --format detail > "$FICHIER"

# Afficher un message de confirmation
echo "Analyse terminée."
echo "Résultat enregistré dans : $FICHIER"
