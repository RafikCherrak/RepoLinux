#!/bin/bash

PREFIX=$1
REPO=$2
N=$3
M=$4

if [ $# -ne 4 ]; then
    echo "Usage: $0 <prefix> <Repo_name> <N> <M_ms>"
    exit 1
fi

mkdir -p "$REPO"

for i in $(seq 1 $N); do
    TIMESTAMP=$(date +"%Y-%m-%d-%H-%M-%S-%3N")
    
    NOM="${PREFIX}_ye_sar-${TIMESTAMP}.txt"
    
    touch "${REPO}/${NOM}"
    
    echo "Créé : ${REPO}/${NOM}"
    
    sleep $(echo "scale=3; $M/1000" | bc)
done

echo "✔ $N fichiers créés dans $REPO"