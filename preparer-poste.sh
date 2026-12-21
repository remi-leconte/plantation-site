#!/bin/sh
# Clone la documentation d'exploitation à côté du site (../exploitation), et branche sur les deux dépôts les hooks
# de .githooks/ (format des messages de commit et des noms de branche). Un dossier déjà présent n'est pas recloné.
set -e
cd "$(dirname "$0")"
site=$(pwd)

if [ -d ../exploitation ]; then
    echo "exploitation : déjà présent"
else
    # Dépôt privé : cloné seulement par un compte qui y a accès, sans demande d'identifiants sinon
    GIT_TERMINAL_PROMPT=0 git clone https://github.com/remi-leconte/plantation-exploitation.git ../exploitation ||
        echo "exploitation : dépôt privé non cloné (accès requis : gh auth login puis gh auth setup-git, et relancer)"
fi

git config core.hooksPath .githooks
if [ -d ../exploitation ]; then
    git -C ../exploitation config core.hooksPath "$site/.githooks"
fi
