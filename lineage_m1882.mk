#
# Copyright (C) 2024-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from m1882 device
$(call inherit-product, device/meizu/m1882/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_m1882
PRODUCT_DEVICE := m1882
PRODUCT_BRAND := Meizu
PRODUCT_MODEL := 16th
PRODUCT_MANUFACTURER := Meizu

PRODUCT_SYSTEM_NAME := meizu_16th_CN

BUILD_FINGERPRINT := "Meizu/meizu_16th_CN/16th:8.1.0/OPM1.171019.026/1594833800:user/release-keys"

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="meizu-user meizu_16th_CN 16th:8.1.0 OPM1.171019.026 1619184508:user release-keys" \
    TARGET_PRODUCT="m1882"

PRODUCT_GMS_CLIENTID_BASE := android-meizu
