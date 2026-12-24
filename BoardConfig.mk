# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2022 The LineageOS Project

DEVICE_PATH := device/samsung/star2lte

# Camera
$(call soong_config_set,samsungCameraVars,extra_ids,50)

# Display
TARGET_SCREEN_DENSITY := 560

# Kernel
TARGET_KERNEL_CONFIG := exynos9810_defconfig
TARGET_KERNEL_ADDITIONAL_FLAGS += SAMSUNG_DTBS=exynos/exynos9810-star2lte-native-display.dtb

# The recovery image only fits its partition with an XZ ramdisk.
BOARD_RAMDISK_USE_XZ := true

# Inherit from the common tree
include device/samsung/exynos9810-common/BoardConfigCommon.mk

# Inherit from the proprietary configuration
include vendor/samsung/star2lte/BoardConfigVendor.mk
