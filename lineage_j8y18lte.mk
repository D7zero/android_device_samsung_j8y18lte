#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product,$(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product,$(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from device
$(call inherit-product, device/samsung/j8y18lte/device.mk)

PRODUCT_NAME := lineage_j8y18lte
PRODUCT_DEVICE := j8y18lte
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := SM-J810G
