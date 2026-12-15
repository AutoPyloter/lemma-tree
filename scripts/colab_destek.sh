#!/usr/bin/env bash
# Colab (ya da herhangi bir güçlü Linux makine) üzerinde ağır keşif/kanıt desteği.
# Kullanım:  bash scripts/colab_destek.sh [oturum_sayisi]
# Çıktı: /tmp/destek_paket.json.xz — depoda `python scripts/destek_paket.py uygula` ile işlenir
set -euo pipefail
set -f
OTURUM=${1:-2}
export PATH="$HOME/.elan/bin:$PATH"
if ! command -v lake >/dev/null; then
  # Sabit sürüm (v4.5.0) ve SHA-256 doğrulaması: değişken `master` dalı çalıştırılmaz
  ELAN_SHA256=a620ff1641616222c8d37c54845492004bb84d6877cdbc944dd65c1aa685bf53
  curl --proto '=https' --proto-redir '=https' --tlsv1.2 -sSfL \
    https://raw.githubusercontent.com/leanprover/elan/v4.5.0/elan-init.sh -o /tmp/elan-init.sh
  echo "$ELAN_SHA256  /tmp/elan-init.sh" | sha256sum -c --quiet -
  bash /tmp/elan-init.sh -y --default-toolchain none >/dev/null
fi
cd "$(dirname "$0")/.."
# Sabitlenmiş numpy tekerleği yalnız CPython 3.12 / x86_64 içindir; kurulamazsa dur
pip -q install --only-binary :all: --require-hashes -r requirements-ci.txt
lake exe cache get >/dev/null
lake build 2>&1 | grep -E "error|Build completed" || true

TARIH=$(date -u +%F)
# 1) Açık varsayımları tüm şablonlarla yeniden dene
python -u scripts/varsayim_dene.py --en-fazla 150 --tarama 12
# 2) Ek keşif oturumları (GitHub'dan daha derin: daha çok aday, daha geniş Mathlib taraması)
for i in $(seq 1 "$OTURUM"); do
  python -u scripts/gunluk.py --tarih "$TARIH" --oturum "colab$i" --en-fazla 30 --tarama 14
done
python scripts/lt.py katalog >/dev/null
# Depoya taşınacak küçük paket: python scripts/destek_paket.py uygula destek_paket.json
python scripts/destek_paket.py olustur > /tmp/destek_paket.json
xz -9 -k -f /tmp/destek_paket.json
echo "DESTEK_BITTI paket: $(wc -c < /tmp/destek_paket.json.xz) bayt (/tmp/destek_paket.json.xz)"
