#!/usr/bin/env bash
set -e

# ==============================================================================
#  myf-linuwu - Interactive Modular Installer (English)
# ==============================================================================

if [ "$EUID" -ne 0 ]; then
  echo "⚠️ Error: Please run this installation script as root (sudo)."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODULE_NAME="linuwu_sense"
MODULE_VERSION="1.0.2"
SRC_DIR="/usr/src/${MODULE_NAME}-${MODULE_VERSION}"
AUTO_YES=false

if [[ "${1:-}" == "-y" || "${1:-}" == "--yes" ]]; then
  AUTO_YES=true
fi

ask_user() {
  local prompt="$1"
  local default="$2"
  if [ "$AUTO_YES" = true ]; then
    return 0
  fi

  while true; do
    read -rp "$prompt [$default]: " response
    response="${response:-$default}"
    case "$response" in
      [Yy]* ) return 0 ;;
      [Nn]* ) return 1 ;;
      * ) echo "Please answer y (yes) or n (no)." ;;
    esac
  done
}

echo "=========================================================="
echo "  🐧 myf-linuwu - Acer WMI/ACPI DKMS Driver Installer"
echo "  Author: @bymayfe | License: GPL-2.0"
echo "=========================================================="
echo ""

# 1. Ask for DKMS module build & install
BUILD_DKMS=true
if ! ask_user "👉 1. Build and install linuwu_sense kernel module via DKMS?" "Y"; then
  BUILD_DKMS=false
fi

# 2. Ask for Immediate Module Load
LOAD_MODULE=true
if [ "$BUILD_DKMS" = true ]; then
  if ! ask_user "👉 2. Load and activate linuwu_sense kernel module immediately?" "Y"; then
    LOAD_MODULE=false
  fi
fi

# 3. Ask for Acer Nitro HWDB keymaps
INSTALL_HWDB=true
if ! ask_user "👉 3. Install Acer Nitro 16 Hardware Keymaps (Fn+F11/F12 brightness & Nitro key)?" "Y"; then
  INSTALL_HWDB=false
fi

echo ""
echo "🚀 Proceeding with installation..."
echo "----------------------------------------------------------"

if [ "$BUILD_DKMS" = true ]; then
  echo "📦 [1/3] Preparing DKMS source directory at ${SRC_DIR}..."
  mkdir -p "${SRC_DIR}"
  cp -fv "${SCRIPT_DIR}/linuwu_sense.c" "${SRC_DIR}/"
  cp -fv "${SCRIPT_DIR}/Makefile" "${SRC_DIR}/"
  cp -fv "${SCRIPT_DIR}/dkms.conf" "${SRC_DIR}/"

  echo "🔨 [2/3] Registering and compiling DKMS module..."
  dkms remove "${MODULE_NAME}/${MODULE_VERSION}" --all 2>/dev/null || true
  dkms add "${MODULE_NAME}/${MODULE_VERSION}" || true
  dkms build "${MODULE_NAME}/${MODULE_VERSION}" --force
  dkms install "${MODULE_NAME}/${MODULE_VERSION}" --force
  echo "✓ DKMS module successfully compiled and installed."

  if [ "$LOAD_MODULE" = true ]; then
    echo "🔄 Activating kernel module..."
    modprobe -r "${MODULE_NAME}" 2>/dev/null || true
    modprobe "${MODULE_NAME}"
    echo "✓ Module linuwu_sense loaded into Linux kernel."
  fi
fi

if [ "$INSTALL_HWDB" = true ]; then
  echo "⌨️ [3/3] Installing HWDB keymaps..."
  if [ -f "${SCRIPT_DIR}/configs/90-acer-nitro-an16.hwdb" ]; then
    cp -fv "${SCRIPT_DIR}/configs/90-acer-nitro-an16.hwdb" /etc/udev/hwdb.d/
    systemd-hwdb update || true
    udevadm trigger /dev/input/event* 2>/dev/null || true
    echo "✓ HWDB keymap installed (Fn+F11/F12 brightness & NitroSense key active)."
  fi
fi

echo "----------------------------------------------------------"
echo "✅ [myf-linuwu] Installation successfully completed!"
echo "📌 Check driver version: cat /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/nitro_sense/version"
