#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Partitions
# 13329498112 came from dodge (9f3314f "dodge: Set super partition block size")
# and was never updated for 13T; LineageOS paganic uses the value below.
BOARD_SUPER_PARTITION_SIZE := 14956888064

# Include the common OEM chipset BoardConfig.
include device/oneplus/sm8750-common/BoardConfigCommon.mk

DEVICE_PATH := device/oneplus/pagani

# Assert
TARGET_OTA_ASSERT_DEVICE := OP60F5L1

# Display
# Stock / LineageOS paganic density (the fork previously carried 560 from
# a4f6e24 "reflect to pagani(13T)").
TARGET_SCREEN_DENSITY := 480

# Kernel
TARGET_KERNEL_ADDITIONAL_FLAGS += CONFIG_PAGANI_DTB=y

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/properties/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103

# Sepolicy
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Include the proprietary files BoardConfig.
include vendor/oneplus/pagani/BoardConfigVendor.mk
