#!/usr/bin/env bash
set -e

# ==============================================================================
#  myf-linuwu - Interactive Modular Installer with Detailed Explanations
# ==============================================================================

if [ "$EUID" -ne 0 ]; then
  echo "⚠️ Error: Please run this installation script as root (sudo)."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODULE_NAME="linuwu_sense"
MODULE_VERSION="1.0.3"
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

echo "=================================================================="
echo "  🐧 myf-linuwu - Acer WMI/ACPI DKMS Driver Installer"
echo "  Author: @bymayfe | License: GPL-2.0"
echo "=================================================================="
echo ""

# ------------------------------------------------------------------------------
# 1. DKMS Module Build & Install
# ------------------------------------------------------------------------------
echo "📌 [Component 1/3] linuwu_sense DKMS Kernel Driver"
echo "   ℹ️  What this does:"
echo "       • Provides kernel-level Acer WMI/ACPI hardware control for Predator & Nitro laptops."
echo "       • Recognizes the Acer Nitro 16 (AN16-42)."
echo "       • Adds live WMI sysfs debugging node at '/sys/.../nitro_sense/raw_profile'."
echo "       • Sends the mode key to user space (KEY_PROG2); it needs the myf-damx daemon to switch modes."
echo "       • Automatically rebuilds on kernel updates via DKMS."
echo ""
BUILD_DKMS=true
if ! ask_user "👉 Build and install linuwu_sense kernel module via DKMS?" "Y"; then
  BUILD_DKMS=false
fi
echo ""

# ------------------------------------------------------------------------------
# 2. Immediate Module Activation
# ------------------------------------------------------------------------------
LOAD_MODULE=true
if [ "$BUILD_DKMS" = true ]; then
  echo "📌 [Component 2/3] Kernel Module Activation"
  echo "   ℹ️  What this does:"
  echo "       • Unloads any legacy/running acer-wmi driver and loads the new linuwu_sense module immediately."
  echo "       • Activates '/sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/' without rebooting."
  echo ""
  if ! ask_user "👉 Load and activate linuwu_sense kernel module immediately?" "Y"; then
    LOAD_MODULE=false
  fi
  echo ""
fi

# ------------------------------------------------------------------------------
# 3. HWDB Keymaps
# ------------------------------------------------------------------------------
echo "📌 [Component 3/3] Hardware Keyboard Keymaps (udev hwdb)"
echo "   ℹ️  What this does:"
echo "       • Maps Fn+F8 to microphone mute and Fn+F11 / Fn+F12 to keyboard brightness."
echo "       • Turns on the microphone LED on the Nitro AN16-42 (after a reboot)."
echo "       • Maps the dedicated NitroSense key (scancode 0xf5) to prog1 for instant GUI launching."
echo "       • Applies hardware mappings for Acer Nitro 16 (AN16-42 & compatible models)."
echo ""
INSTALL_HWDB=true
if ! ask_user "👉 Install Acer Nitro 16 Hardware Keymaps (Fn+F8/F11/F12 & Nitro key)?" "Y"; then
  INSTALL_HWDB=false
fi
echo ""

echo "=================================================================="
echo "🚀 Proceeding with installation..."
echo "=================================================================="

if [ "$BUILD_DKMS" = true ]; then
  echo "📦 [1/3] Preparing DKMS source directory at ${SRC_DIR}..."
  mkdir -p "${SRC_DIR}"
  cp -fv "${SCRIPT_DIR}/linuwu_sense.c" "${SRC_DIR}/"
  cp -fv "${SCRIPT_DIR}/Makefile" "${SRC_DIR}/"
  cp -fv "${SCRIPT_DIR}/dkms.conf" "${SRC_DIR}/"

  echo "🔨 [2/3] Registering and compiling DKMS module..."
  # Also clear older versions, which would compete with this one
  for old in $(dkms status "${MODULE_NAME}" | sed -n "s#^${MODULE_NAME}/\([^,:]*\).*#\1#p" | sort -u); do
    dkms remove "${MODULE_NAME}/${old}" --all 2>/dev/null || true
  done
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
    echo "✓ HWDB keymap installed. Log out and back in to use Fn+F8."
  fi
  # The LED setting is only known to work on this model
  if [ "$(cat /sys/class/dmi/id/product_name 2>/dev/null)" = "Nitro AN16-42" ]; then
    install -m 644 "${SCRIPT_DIR}/configs/acer-nitro-micmute-led.conf" /etc/modprobe.d/
    echo "✓ Microphone LED setting installed. It takes effect after a reboot."
  fi
fi

echo "=================================================================="
echo "✅ [myf-linuwu] Installation successfully completed!"
echo "📌 Check driver version: cat /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/nitro_sense/version"
echo "=================================================================="
