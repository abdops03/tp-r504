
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
# je recupere le codename de l'OS
SUITE=$(lsb_release --codename --short)

# Lancer Debsecan
# Le résultat est enregistré dans le fichier du jour
debsecan --suite "$SUITE" --format detail > "$FICHIER"


# Afficher un message de confirmation
echo "Analyse terminée."
echo "Résultat enregistré dans : $FICHIER"
