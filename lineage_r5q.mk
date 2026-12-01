#
# SPDX-FileCopyrightText: 2020-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# CAS: only the AIDL service (com.android.hardware.cas). The HIDL 1.2 service is
# 32-bit and the 23.2 image generator only asks for 64-bit variants of it.
# Read by base_vendor.mk, so it must be set before the inherits below.
TARGET_REQUIRES_HIDL_CAS_HAL := false

# Inherit from those products. Most specific first.
# 32-bit userspace is needed (stock camera stack is 32-bit on sm8150), so not _only.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from r5q device
$(call inherit-product, device/samsung/r5q/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_r5q
PRODUCT_DEVICE := r5q
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G770F

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Stock G770FXXS9HXA1 identifiers: all shipped blobs are from this build
# (vendor ro.vendor.build.fingerprint; description in the matching format)
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="r5qnaxx-user 11 RP1A.200720.012 G770FXXS9HXA1 release-keys" \
    BuildFingerprint=samsung/r5qnaxx/r5q:11/RP1A.200720.012/G770FXXS9HXA1:user/release-keys \
    DeviceProduct=r5qnaxx \
    SystemName=r5qnaxx
