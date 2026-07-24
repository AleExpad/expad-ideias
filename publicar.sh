#!/bin/bash

echo "🚀 Publicando backlog de ideias..."

SITE=~/Desktop/Expad\ 2.0/expad-ideias-site

# Pega o data.json mais recente exportado pelo botão "Exportar" do site
if [ -f ~/Downloads/data.json ]; then
  cp ~/Downloads/data.json "$SITE/data.json"
  rm ~/Downloads/data.json
  echo "✓ data.json atualizado"
else
  echo "ℹ️  Sem data.json novo em Downloads — publicando o que já está no repo (ou clique 'Exportar' no site antes)"
fi

cd "$SITE"
git add .
git commit -m "update: backlog $(date '+%d/%m/%Y %H:%M')"
git pull origin gh-pages --rebase
git push origin gh-pages

echo "✅ Publicado! ideias.expad.co"
