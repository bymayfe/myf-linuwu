#!/usr/bin/env bash
set -e

if [ "$EUID" -ne 0 ]; then
  echo "⚠️ Lütfen bu scripti root (sudo) yetkisiyle çalıştırın."
  exit 1
fi

MODULE_NAME="linuwu_sense"
MODULE_VERSION="1.0.2"
SRC_DIR="/usr/src/${MODULE_NAME}-${MODULE_VERSION}"

echo "🚀 [myf-linuwu] Kurulum başlatılıyor..."

# Hedef dizini hazırla
mkdir -p "${SRC_DIR}"
cp -fv linuwu_sense.c Makefile dkms.conf "${SRC_DIR}/"

# Eski dkms kaydını temizle (varsa)
dkms remove "${MODULE_NAME}/${MODULE_VERSION}" --all 2>/dev/null || true

# DKMS ile derle ve kur
echo "📦 DKMS modülü derleniyor ve kuruluyor..."
dkms add "${MODULE_NAME}/${MODULE_VERSION}" || true
dkms build "${MODULE_NAME}/${MODULE_VERSION}" --force
dkms install "${MODULE_NAME}/${MODULE_VERSION}" --force

# Modülü yeniden yükle
echo "🔄 Kernel modülü yükleniyor..."
modprobe -r "${MODULE_NAME}" 2>/dev/null || true
modprobe "${MODULE_NAME}"

echo "✅ [myf-linuwu] Kurulum başarıyla tamamlandı!"
echo "📌 Test etmek için: cat /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/nitro_sense/version"
