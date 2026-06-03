#!/bin/bash

#Entête
echo "=== AMA Piscine - Setup Jour1==="
echo ""

#1-Affichage du chemin absolu du dossier actuel
echo "Le chemin absolu de l'actuel dossier est :"
pwd
echo ""

#2-Affichage du contenu de ce dossier avec les details
echo "Ce dossier contient :"
ls -l
echo ""

#3-Creation d'un dossier s'il n'existe pas
echo "[INFO] Verification du dossier ama_piscine..."
if [ -d "ama_piscine" ]; then
    echo "Le dossier ama_piscine exite déja. On continue alors !"
else
    mkdir ama_piscine
    echo "Dossier ama_piscine créé."
fi
echo ""

# 4-Entrée dans ama_piscine avec confirmation
echo "Entrée dans ama_piscine avec confirmation :"
cd ama_piscine
pwd
echo ""

#5-Création des sous-dossiers
echo "Création des dossier jour1 jour2 jour3 ..."
mkdir jour1 jour2 jour3
echo "Bien créés !"
echo ""

#6-Entrée dans jour1 et crétion des fichiers
echo "Entrée dans jour1 et crétion des fichiers..."
cd jour1
touch script.sh notes.txt donnees.csv rapport.md
echo "Bien créés !"
echo ""

#7-Affichage 
echo "Affichage du contenu de jour1 avec les details"
ls -l
echo ""

#8-Ecriture
echo "Ecriture dans notes.txt"
echo "AMA = Piscine Cohorte 2 = Jour1" > notes.txt
echo ""

#9-Ajout de lignes
echo "Etudiant : Modeste" >> notes.txt
echo "Date :O1/O6/2026" >> notes.txt
echo "Statut : En cours" >> notes.txt

#10-Affichage du resultat
echo "--------Contenu complet de notes.txt:--------"
cat notes.txt
echo ""

#11-Affichage de la ligne 1
echo "Premiere ligne"
head -n 1 notes.txt
echo ""

#12- Affichage de la ligne 12
echo "Derniere ligne"
tail -n 1 notes.txt
echo ""

#13-Nombre de lignes
echo "Le nombre de ligne est :"
wc -l notes.txt
echo ""

#14- Recherche de mot
grep -n "Statut" notes.txt
echo ""

#15-Copie
echo "Copies de notes.txt..."
cp jour1/notes.txt jour2/
cp jour1/notes.txt jour3/
echo "Bien copié"
echo ""

#16-Remontée 
echo "Remontée dans ama_piscine et Affichage de Aborescence"
cd ..
ls -R
echo ""

#17- Renommage 
echo "Renommage de donnees.csv"
mv jour1/donnees.csv jour1/resultats_jour1.csv
echo ""

#18- Deplacement
echo "Deplacement de rapport.md"
mv jour1/rapport.md jour2/
echo ""

#19-Suppression
echo "Suppression du fichier script.sh"
rm -f jour1/script.sh
echo ""

#20-Verification
echo "Verification du contenu de chaque dossier"
ls jour1 jour2 jour3
echo ""

#21-Recherche des fichier
echo "Les fichiers .txt sont :"
find . -name "*.txt" 
echo ""

#22-Recherche de fichier par nom
echo "Les fichiers contenant notes sont :"
find . -name "*notes*"
echo ""

#23-Vérification version python
echo "[INFO] Verification de la version de python..."
if command -v python ]; then
    echo "Python est installé."
    python --version
else
    echo "Python n'est pas installé."
    exit 1
fi
echo ""

#24-Affichage du chemin complet de l'executable Python
echo "Chemin vers python :"
which python
echo ""

#25-Liste des librairies
echo "Affichage de toutes les librairies"
pip list
echo ""

echo "Redirection des librairies"
pip list > jour1/librairies.txt
echo ""

#Vérification des librairies demandées
echo "-------Vérification des librairies demandées-----"
for lib in numpy scipy sympy; do
    if python -c "import $lib" 2>/dev/null; then
        echo "[OK] $lib"
    else
        echo "[MANQUANTE] $lib"
    fi
done  
echo ""

#Récapitulatif complet
echo "--------RECAPITULATIF COMPLET----------"

echo "Arborescence créée"
ls -R
echo ""

echo "Contenu de notes.txt"
cat jour1/notes.txt
echo ""

echo "Listes des librairies vérifiées"
cat jour1/librairies.txt
echo ""

#Message de fin
echo "Script terminé avec succès"



