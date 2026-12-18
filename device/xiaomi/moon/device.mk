LOCAL_PATH := device/xiaomi/moon

# A/B & Dynamic Partitions
AB_OTA_UPDATER := true
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Recovery fstab & init
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/init.recovery.hardware.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.hardware.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6768.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6768.rc

# Fastbootd & bootctrl
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-service

# Build vendor_boot image
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true

# Recovery-only build does not ship kernel image for VINTF check
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
