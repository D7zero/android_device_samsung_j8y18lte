$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/samsung/j8y18lte/device.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_j8y18lte
PRODUCT_DEVICE := j8y18lte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-J810G
PRODUCT_MANUFACTURER := samsung
