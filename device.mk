TARGET_DEVICE_PATH := device/samsung/j8y18lte

# Inherit from mainline/qcom-common
TARGET_QCOM_SOC_FAMILY := msm8953
$(call inherit-product, device/mainline/qcom-common/mainline_qcom-common.mk)

# Display & Dalvik
PRODUCT_AAPT_PREF_CONFIG := xhdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1480
TARGET_HAS_IR := false
TARGET_BOOTANIMATION_HALF_RES := true
$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Bluetooth Class of Device (Smartphone: 90,2,12)
PRODUCT_ODM_PROPERTIES += \
    bluetooth.device.class_of_device=90,2,12

# Camera
PRODUCT_PACKAGES += \
    libcamera_camera_hal.yaml

# Disable suspend until verified on device
TARGET_SUPPORTS_SUSPEND ?= false

# HIDL
PRODUCT_PACKAGES += \
    vndservicemanager

# Init & Modules
$(call soong_config_set,mainline_common_libinit,set_properties_from,devicetree)
PRODUCT_VENDOR_PROPERTIES += vendor.remoteproc.4080000_remoteproc.ignore=1
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_PACKAGES += \
    fstab.j8y18lte \
    fstab.j8y18lte.ramdisk \
    init.j8y18lte.rc \
    ueventd.j8y18lte.rc \
    use_memfd.rc \
    modules.load.normal \
    zram.rc

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml

# Scoped Storage
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Shipping API level & VINTF
TARGET_FOLLOWS_LATEST_SHIPPING_API_LEVEL := true
TARGET_FOLLOWS_LATEST_VINTF_TARGET_LEVEL := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(TARGET_DEVICE_PATH)
