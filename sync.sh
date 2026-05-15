#!/bin/bash

# Script per automatizzare commit e push su GitHub

# Controlla se è stato fornito un messaggio di commit
if [ -z "$1" ]; then
    echo "Errore: Inserisci un messaggio per il commit."
    echo "Utilizzo: ./sync.sh \"messaggio del commit\" [nome_branch]"
    exit 1
fi

COMMIT_MSG=$1
# Se il secondo argomento è vuoto, usa il branch corrente
BRANCH_NAME=${2:-$(git rev-parse --abbrev-ref HEAD)}

echo "🚀 Inizio sincronizzazione su branch: $BRANCH_NAME..."

# Aggiunge tutte le modifiche
git add .

# Esegue il commit
git commit -m "$COMMIT_MSG"

# Esegue il push
echo "📤 Invio modifiche a origin/$BRANCH_NAME..."
git push origin "$BRANCH_NAME"

if [ $? -eq 0 ]; then
    echo "✅ Sincronizzazione completata con successo!"
else
    echo "❌ Errore durante il push. Controlla la tua connessione o le credenziali."
fi
