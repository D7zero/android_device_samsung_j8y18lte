TARGET_DEVICE_PATH := device/samsung/j8y18lte

$(call inherit-product, device/mainline/qcom-common/mainline_qcom-common.mk)

# SoC & Display
TARGET_QCOM_SOC_FAMILY := msm8953
PRODUCT_AAPT_PREF_CONFIG := xhdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1480
TARGET_HAS_IR := false
$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Init & Modules
$(call soong_config_set,mainline_common_libinit,set_properties_from,devicetree)
PRODUCT_VENDOR_PROPERTIES += vendor.remoteproc.4080000_remoteproc.ignore=1
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_COPY_FILES += \
    $(TARGET_DEVICE_PATH)/fstab/fstab.j8y18lte:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.j8y18lte \
    $(TARGET_DEVICE_PATH)/fstab/fstab.j8y18lte:$(TARGET_COPY_OUT_RAMDISK)/fstab.j8y18lte \
    $(TARGET_DEVICE_PATH)/init/init.j8y18lte.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.j8y18lte.rc \
    $(TARGET_DEVICE_PATH)/modprobe/modules.load.normal:$(TARGET_COPY_OUT_VENDOR)/etc/modules.load.normal
