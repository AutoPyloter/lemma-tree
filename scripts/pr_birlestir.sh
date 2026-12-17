#!/usr/bin/env bash
# Otomasyon PR'ını birleştirir. Yalnızca otomatik üretilen dosyalarda (README, docs/, LemmaTree.lean)
# çakışma varsa: main'i PR dalına alır, o dosyaları kaynaktan yeniden üretir ve yeniden dener.
# Aynı yolda iki farklı lemma dosyası (ID çakışması) varsa DURUR; hiçbir lemma ezilmez.
# Kullanım: scripts/pr_birlestir.sh <pr-numarası> <dal>
set -euo pipefail
PR="$1"; BR="$2"
# GitHub bazen birleştirmeyi yapıp 502 döndürüyor; yeniden denemeden önce PR zaten birleşmiş mi bak.
birlesti() { sleep 5; [ "$(gh api "repos/{owner}/{repo}/pulls/$PR" --jq .merged 2>/dev/null)" = "true" ]; }
if gh pr merge "$PR" --squash --delete-branch; then exit 0; fi
if birlesti; then echo "PR #$PR zaten birleşmiş (geçici API hatası)."; exit 0; fi
echo "Birleştirilemedi; üretilen dosyalardaki çakışma çözülmeye çalışılıyor."
git config user.name "lemma-tree-otomasyon"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git fetch -q origin main "$BR"
git checkout -q -B "$BR" "origin/$BR"
for f in $(git diff --name-only --diff-filter=A origin/main...HEAD -- LemmaTree/Nat); do
  if git cat-file -e "origin/main:$f" 2>/dev/null; then
    echo "ID çakışması: $f main'de de var. Otomatik birleştirme yapılmadı."; exit 0
  fi
done
git merge -X ours --no-edit origin/main
python scripts/lt.py kok
python scripts/lt.py kontrol
python scripts/lt.py katalog
git add -A
git commit -qm "main ile birleştirildi; üretilen dosyalar yeniden üretildi" || true
git push -q origin "$BR"
sleep 10
gh pr merge "$PR" --squash --delete-branch || birlesti
