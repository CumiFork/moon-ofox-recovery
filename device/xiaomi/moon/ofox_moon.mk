$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_DEVICE := moon
PRODUCT_NAME := ofox_moon
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 24040RN64Y
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true
