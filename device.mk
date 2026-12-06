#
# Copyright (C) 2024-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

PRODUCT_PACKAGES += \
    WifiOverlayM1882

# Sensors
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors/bh1726_0.json:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/config/bh1726_0.json \
    $(LOCAL_PATH)/configs/sensors/config_list.txt:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/config/config_list.txt \
    $(LOCAL_PATH)/configs/sensors/sdm845_bh1726_0.json:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/config/sdm845_bh1726_0.json \
    $(LOCAL_PATH)/configs/sensors/sdm845_icm206xx_0.json:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/config/sdm845_icm206xx_0.json

# Inherit from sdm845-common
$(call inherit-product, device/meizu/sdm845-common/sdm845.mk)

# Inherit from the proprietary version
$(call inherit-product, vendor/meizu/m1882/m1882-vendor.mk)
