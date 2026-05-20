#!/bin/bash

REPO=$1

if [ $# -ne 1 ]; then
    echo "Usage: $0 <Repo_name>"
    exit 1
fi

if [ ! -d "$REPO" ]; then
    echo "Erreur : le dossier '$REPO' n'existe pas."
    exit 1
fi

mkdir -p "Root"

for FILEPATH in "${REPO}"/*.txt; do

    [ -f "$FILEPATH" ] || continue

    FILENAME=$(basename "$FILEPATH")

    SANS_EXT="${FILENAME%.txt}"

    PREFIX=$(echo "$SANS_EXT" | cut -d'_' -f1)

    DATE_PART=$(echo "$SANS_EXT" | cut -d'-' -f2-)

    ANNEE=$(echo "$DATE_PART"   | cut -d'-' -f1)
    MOIS=$(echo "$DATE_PART"    | cut -d'-' -f2)
    JOUR=$(echo "$DATE_PART"    | cut -d'-' -f3)
    HEURE=$(echo "$DATE_PART"   | cut -d'-' -f4)
    MINUTE=$(echo "$DATE_PART"  | cut -d'-' -f5)
    SECONDE=$(echo "$DATE_PART" | cut -d'-' -f6)
    MS=$(echo "$DATE_PART"      | cut -d'-' -f7)

    NOUVEAU_NOM="${MINUTE}${SECONDE}${MS}.dat"

    DEST_DIR="Root/${REPO}/${PREFIX}/${ANNEE}/${MOIS}/${JOUR}/${HEURE}"

    mkdir -p "$DEST_DIR"

    ANCIEN_CHEMIN=$(realpath "$FILEPATH")

    mv "$FILEPATH" "${DEST_DIR}/${NOUVEAU_NOM}"

    echo "$FILENAME"              >  "${DEST_DIR}/${NOUVEAU_NOM}"
    echo "$ANCIEN_CHEMIN"         >> "${DEST_DIR}/${NOUVEAU_NOM}"
    echo "creation_script.sh"     >> "${DEST_DIR}/${NOUVEAU_NOM}"

    chmod 400 "${DEST_DIR}/${NOUVEAU_NOM}"

    echo "✔ ${FILENAME}  →  ${DEST_DIR}/${NOUVEAU_NOM}"

done

echo ""
echo "✔ Réorganisation de '$REPO' terminée dans Root/"