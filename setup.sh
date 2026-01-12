#!/bin/bash

# setup.sh - Setup script for Nothing Phone 2a (Aerodactyl)
# Run this script from the root of your source tree (e.g., ~/lunaris)
# Usage: ./device/nothing/Aerodactyl/setup.sh

BRANCH="lineage-23.0"
TOP_DIR=$(pwd)

echo "Setting up Nothing Phone 2a (Aerodactyl)..."

# 1. Clone Dependencies (based on your trees.sh)
echo "Cloning dependencies..."

# Device Trees
if [ ! -d "device/nothing/Aerodactyl" ]; then
    git clone -b $BRANCH https://github.com/Nothing-2A/android_device_nothing_Aerodactyl.git device/nothing/Aerodactyl
fi
if [ ! -d "device/nothing/Aerodactyl-kernel" ]; then
    git clone -b $BRANCH https://github.com/Nothing-2A/android_device_nothing_Aerodactyl-kernel device/nothing/Aerodactyl-kernel
fi

# Vendor Trees
if [ ! -d "vendor/nothing/Aerodactyl" ]; then
    git clone -b $BRANCH https://gitlab.com/nothing-2a/proprietary_vendor_nothing_Aerodactyl.git vendor/nothing/Aerodactyl
fi
if [ ! -d "vendor/nothing/Pacman" ]; then
    git clone -b $BRANCH https://gitlab.com/nothing-2a/proprietary_vendor_nothing_Pacman.git vendor/nothing/Pacman
fi
if [ ! -d "vendor/nothing/PacmanPro" ]; then
    git clone -b $BRANCH https://gitlab.com/nothing-2a/proprietary_vendor_nothing_PacmanPro.git vendor/nothing/PacmanPro
fi

# Hardware Trees
if [ ! -d "device/mediatek/sepolicy_vndr" ]; then
    git clone -b $BRANCH https://github.com/Nothing-2A/android_device_mediatek_sepolicy_vndr device/mediatek/sepolicy_vndr
fi
if [ ! -d "hardware/mediatek" ]; then
    git clone -b $BRANCH https://github.com/Nothing-2A/android_hardware_mediatek hardware/mediatek
fi
if [ ! -d "hardware/nothing" ]; then
    git clone -b $BRANCH https://github.com/Nothing-2A/android_hardware_nothing hardware/nothing
fi

# 2. Apply Patches
echo "Applying patches..."
PATCH_DIR="$TOP_DIR/device/nothing/Aerodactyl/patches"

if [ -d "$PATCH_DIR" ]; then
    # Frameworks Base (UDFPS Fixes)
    echo "Applying frameworks/base patch..."
    cd "$TOP_DIR/frameworks/base"
    git apply "$PATCH_DIR/frameworks_base_udfps.patch"
    
    # Packages Apps Aperture (60FPS Fix)
    echo "Applying Aperture patch..."
    cd "$TOP_DIR/packages/apps/Aperture"
    git am "$PATCH_DIR/packages_apps_Aperture.patch"

    # External Wpa Supplicant 8 (WAPI/MediaTek Fixes)
    echo "Applying wpa_supplicant_8 patch..."
    cd "$TOP_DIR/external/wpa_supplicant_8"
    git am "$PATCH_DIR/external_wpa_supplicant_8.patch"
else
    echo "Patch directory not found at $PATCH_DIR! Skipping patches."
fi

echo "Setup complete! You can now build."
