#
# Copyright (C) 2022-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/oppo/CPH2481/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_CPH2481
PRODUCT_DEVICE := CPH2481
PRODUCT_MANUFACTURER := OPPO
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := CPH2481

# Build info (placeholder, sesuaikan dengan fingerprint stock ColorOS 15 CPH2481)
PRODUCT_SYSTEM_NAME := CPH2481
BUILD_FINGERPRINT := OPPO/CPH2481/CPH2481:15/AP3A.240905.015.A2/CPH248122282_15.0.0.2000:user/release-keys

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="CPH2481-user 15 AP3A.240905.015.A2 CPH248122282_15.0.0.2000 release-keys"

PRODUCT_GMS_CLIENTID_BASE := android-oppo
