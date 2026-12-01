#
# SPDX-FileCopyrightText: 2020-2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/r5q

# r5q launched with Android 10 and has a real super partition (read by the common tree)
TARGET_SAMSUNG_HAS_SUPER_PARTITION := true

# Partitions (sizes from the lineage-18.1 r5q tree, taken from the stock PIT)
# TODO(device): re-check against the PIT of the phone (samloader dump-pit).
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_CACHEIMAGE_PARTITION_SIZE := 629145600
BOARD_DTBOIMG_PARTITION_SIZE := 33554432
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 82726912

BOARD_SUPER_PARTITION_SIZE := 8053063680
# BOARD_SUPER_PARTITION_SIZE - 4 MiB overhead
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 8048869376

# Inherit from sm8150-common
include device/samsung/sm8150-common/BoardConfigCommon.mk

# Boot image: unlike gts6l (header v1, Image-dtb), r5q uses header v2 with a separate
# DTB section. Values from the stock G770FXXS9HXA1 boot.img header (uncompressed Image).
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_MKBOOTIMG_ARGS := \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x02000000 \
    --second_offset 0x00000000 \
    --tags_offset 0x01e00000 \
    --dtb_offset 0x01f00000 \
    --board SRPSG08A009

# The common fstab.qcom describes the gts6l layout; r5q mounts metadata from its own
# partition and dynamic partitions from super, so it uses fstab.r5q instead.
BOARD_KERNEL_CMDLINE += androidboot.fstab_suffix=r5q
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/init/fstab.r5q

# Display (stock ro.sf.lcd_density)
TARGET_SCREEN_DENSITY := 420

# Kernel (sm8150-common kernel, lineage-24.0-r5q branch)
TARGET_KERNEL_CONFIG := r5q_eur_open_defconfig

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Security patch (stock ro.vendor.build.security_patch, G770FXXS9HXA1)
VENDOR_SECURITY_PATCH := 2024-02-01

# CAS: the stock lazy android.hardware.cas@1.2 service is used, not the one from source
TARGET_REQUIRES_HIDL_CAS_HAL := false
