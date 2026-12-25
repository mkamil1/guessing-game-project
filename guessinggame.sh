#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
    ls -1 | wc -l
}

correct_count=$(get_file_count)
guess=-1

echo "Devinez combien de fichiers se trouvent dans le répertoire courant :"

while [[ $guess -ne $correct_count ]]; do
    read -p "Votre proposition : " guess

    if ! [[ $guess =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
        continue
    fi

    if [[ $guess -lt $correct_count ]]; then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $correct_count ]]; then
        echo "Trop haut ! Essayez encore."
    fi
done

echo "Félicitations ! Il y a bien $correct_count fichiers dans ce répertoire."
