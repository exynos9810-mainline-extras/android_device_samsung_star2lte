# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2022 The LineageOS Project

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Native DECON signals a present fence when scanout completes.
TARGET_EXYNOS9810_NATIVE_PRESENT_FENCES := true

# Inherit from the common tree
$(call inherit-product, device/samsung/exynos9810-common/common.mk)

# Inherit proprietary files
$(call inherit-product, vendor/samsung/star2lte/star2lte-vendor.mk)

# Setup dalvik vm configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

# Display
PRODUCT_VENDOR_PROPERTIES += vendor.mesa.pan.mesa.debug=noafbc

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/display_id_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_0.xml

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# Where to hold the phone, on the NFC page of Settings
PRODUCT_PACKAGES += \
    NfcDetectionPointOverlayStar2lte
