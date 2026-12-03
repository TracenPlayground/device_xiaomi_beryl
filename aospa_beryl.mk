#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Define before aospa-target.mk so device/qcom/common/common.mk skips QCOM targets.
TARGET_BOARD_PLATFORM := mt6855

# Exclude colliding Lineage health, unused XiaomiEsimSwitcher, and unused QCOM dirs.
PRODUCT_SOURCE_ROOT_DIRS += \
    -hardware/lineage/interfaces/health \
    -hardware/xiaomi/packages/EsimSwitcher \
    -hardware/xiaomi/packages/Euicc \
    -vendor/qcom/common \
    -vendor/qcom/opensource/data-ipa-cfg-mgr \
    -vendor/qcom/opensource/data-ipa-cfg-mgr-legacy \
    -vendor/qcom/opensource/dataservices \
    -vendor/qcom/opensource/libvmmem \
    -vendor/qcom/opensource/thermal-hal

# Vanilla by default for initial bring-up; pass -g or TARGET_DISABLES_GMS=false for GMS.
TARGET_DISABLES_GMS ?= true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from beryl device.
$(call inherit-product, device/xiaomi/beryl/device.mk)

# Inherit from the AOSPA/PenguinOS configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_DEVICE := beryl
PRODUCT_NAME := aospa_beryl
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 14 5G
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 16 BP2A.250605.031.A3 OS3.0.301.0.WOQMIXM release-keys" \
    BuildFingerprint=Redmi/beryl/beryl:16/BP2A.250605.031.A3/OS3.0.301.0.WOQMIXM:user/release-keys

# PenguinOS/AOSPA features.
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_HAS_UDFPS := true
TARGET_USES_BLUR := true
