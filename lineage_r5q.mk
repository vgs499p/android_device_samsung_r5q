#
# SPDX-FileCopyrightText: 2020-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
# 32-bit userspace is needed (stock camera stack is 32-bit on sm8150), so not _only.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
# The stock HIDL CAS service is shipped from the stock vendor (see sm8150-common)
TARGET_REQUIRES_HIDL_CAS_HAL := false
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

# TODO(firmware): stock identifiers of the firmware the blobs are extracted from
# (vendor ro.vendor.build.fingerprint), e.g.
# PRODUCT_BUILD_PROP_OVERRIDES += \
#     BuildDesc="r5qnaxx-user 13 TP1A.220624.014 G770FXX... release-keys" \
#     BuildFingerprint=samsung/r5qnaxx/r5q:13/TP1A.220624.014/G770FXX...:user/release-keys \
#     DeviceProduct=r5qnaxx \
#     SystemName=r5qnaxx
