#!/bin/bash


SCRIPT_CREATION="./creation_script.sh"
SCRIPT_REORG="./reorganization_script.sh"
N=5
M=200


if [ ! -f "$SCRIPT_CREATION" ]; then
    echo "Erreur : creation_script.sh introuvable"
    exit 1
fi

if [ ! -f "$SCRIPT_REORG" ]; then
    echo "Erreur : reorganization_script.sh introuvable"
    exit 1
fi

echo "=========================================="
echo "   ÉTAPE 1 : Création des fichiers"
echo "=========================================="


echo ""
echo "--- Repo_devops ---"
$SCRIPT_CREATION git       Repo_devops     $N $M
$SCRIPT_CREATION terraform Repo_devops     $N $M
$SCRIPT_CREATION aws       Repo_devops     $N $M


echo ""
echo "--- Repo_data ---"
$SCRIPT_CREATION spark  Repo_data     $N $M
$SCRIPT_CREATION scala  Repo_data     $N $M
$SCRIPT_CREATION gcp    Repo_data     $N $M

echo ""
echo "--- Repo_fonctionel ---"
$SCRIPT_CREATION spec    Repo_fonctionel  $N $M
$SCRIPT_CREATION postman Repo_fonctionel  $N $M
$SCRIPT_CREATION sql     Repo_fonctionel  $N $M


echo ""
echo "=========================================="
echo "   ÉTAPE 2 : Réorganisation"
echo "=========================================="

$SCRIPT_REORG Repo_devops
$SCRIPT_REORG Repo_data
$SCRIPT_REORG Repo_fonctionel

echo ""
echo "=========================================="
echo "   ÉTAPE 3 : Vérification finale"
echo "=========================================="

echo ""
echo "--- Arborescence Root/ ---"
find Root/ -type f

echo ""
echo "--- Permissions des fichiers ---"
find Root/ -type f -name "*.dat" | head -5 | xargs ls -l

echo ""
echo "--- Contenu d'un fichier .dat exemple ---"
EXEMPLE=$(find Root/ -type f -name "*.dat" | head -1)
echo "Fichier : $EXEMPLE"
echo "Contenu :"
cat "$EXEMPLE"

echo ""
echo "✔ TP terminé avec succès !"