#!/usr/bin/env bash
set -e

if [ "$EUID" -ne 0 ]; then
  echo "⚠️ Lütfen bu scripti root (sudo) yetkisiyle çalıştırın."
  exit 1
fi

MODULE_NAME="linuwu_sense"
MODULE_VERSION="1.0.2"

echo "🗑️ [myf-linuwu] Kaldırılıyor..."
modprobe -r "${MODULE_NAME}" 2>/dev/null || true
dkms remove "${MODULE_NAME}/${MODULE_VERSION}" --all 2>/dev/null || true
rm -rf "/usr/src/${MODULE_NAME}-${MODULE_VERSION}"

echo "✅ [myf-linuwu] Başarıyla kaldırıldı."
