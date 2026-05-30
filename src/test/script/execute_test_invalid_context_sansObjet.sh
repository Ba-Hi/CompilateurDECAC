#!/bin/bash

cd "$(dirname "$0")"/../../.. || exit 1

TEST_DIR="src/test/deca/context/invalid/sansObjet"
DECAC="./src/main/bin/decac"

# Couleurs pour l'affichage
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "---------------------------------------------"
echo "    TESTS CONTEXTE INVALIDES (SANS OBJET)"
echo "    Objectif : Vérifier les messages d'erreur"
echo "---------------------------------------------"

# On boucle sur chaque fichier .deca
for file in "$TEST_DIR"/*.deca; do
    filename=$(basename "$file")
    
    echo "Fichier : $filename"

    # 1. Compilation avec l'option -v (verification contextuelle uniquement)
    # On capture la sortie standard ET l'erreur (2>&1) dans une variable
    output=$($DECAC -v "$file" 2>&1)
    return_code=$?
    
    # 2. Vérification
    if [ $return_code -ne 0 ]; then
        # C'est ce qu'on veut : la compilation a échoué
        echo -e "Statut  : ${GREEN}OK (Échec de compilation attendu)${NC}"
        echo "Message d'erreur du compilateur :"
        echo "$output"
    else
        # Problème : le fichier invalide a été compilé avec succès
        echo -e "Statut  : ${RED}KO (Le fichier aurait dû échouer !)${NC}"
    fi
    
    echo "---------------------------------------------"
done