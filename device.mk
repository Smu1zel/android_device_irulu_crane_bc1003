# SPDX-License-Identifier: Apache-2.0
# Device makefile for iRULU AL101 (Allwinner A10 / sun4i)

LOCAL_PATH := device/irulu/crane_bc1003

# Android 11 shipping API level (needed for memfd + modern VNDK)
PRODUCT_SHIPPING_API_LEVEL := 30

# Ignore VINTF kernel check because it won't line up anyways
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# Low-RAM / 1 GB tablet configuration
$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    ro.lmk.use_psi=true \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=96m \
    dalvik.vm.heapsize=256m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=4m

# Mainline Linux 6.12 compatibility properties (verified on x86 bringup)
PRODUCT_PROPERTY_OVERRIDES += \
    sys.use_memfd=true \
    persist.sys.fuse=true \
    service.adb.tcp.port=5555

# Display & Graphics (Mali-400 MP = OpenGL ES 2.0 = 0x00020000 = 131072)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.opengles.version=131072 \
    ro.sf.lcd_density=160 \
    ro.hardware.gralloc=minigbm \
    ro.hardware.hwcomposer=drm_minigbm \
    ro.hardware.egl=mesa \
    hwc.drm.device=/dev/dri/card1 \
    debug.drm.mode.force=1024x600

# Mesa3D (Lima + KMSRO) + minigbm + drm_hwcomposer + Graphics HIDL HALs
PRODUCT_PACKAGES += \
    libGLES_mesa \
    gralloc.minigbm \
    hwcomposer.drm_minigbm \
    android.hardware.drm@1.0-impl \
    android.hardware.drm@1.0-service \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.mapper@2.0-impl-2.1 \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service

# Health / Battery (AXP209) & Power HALs
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    android.hardware.power@1.0-impl \
    android.hardware.power@1.0-service

# Audio (generic / TinyALSA on sun4i-codec)
PRODUCT_PACKAGES += \
    audio.primary.default \
    audio.r_submix.default \
    audio.usb.default \
    android.hardware.audio@6.0-impl \
    android.hardware.audio.effect@6.0-impl \
    android.hardware.audio.service

# Wi-Fi (mainline RTL8188EU via rtl8xxxu / nl80211)
PRODUCT_PACKAGES += \
    wpa_supplicant \
    android.hardware.wifi@1.0-service

# Keymaster & Gatekeeper (software implementations for bringup)
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service \
    android.hardware.gatekeeper@1.0-service.software

# Rootdir (ramdisk + vendor init/fstab/ueventd)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/fstab.sun4i:$(TARGET_COPY_OUT_RAMDISK)/fstab.sun4i \
    $(LOCAL_PATH)/rootdir/fstab.sun4i:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.sun4i \
    $(LOCAL_PATH)/rootdir/init.sun4i.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.sun4i.rc \
    $(LOCAL_PATH)/rootdir/boot_diagnostics.sh:$(TARGET_COPY_OUT_VENDOR)/etc/boot_diagnostics.sh \
    $(LOCAL_PATH)/rootdir/ueventd.sun4i.rc:$(TARGET_COPY_OUT_VENDOR)/ueventd.rc

# Input configs (sun4i-ts resistive touchscreen + LRADC keys)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sun4i-ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/sun4i-ts.idc \
    $(LOCAL_PATH)/configs/sun4i-lradc-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/1c22800.lradc.kl

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/tablet_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.ethernet.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.ethernet.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.software.app_widgets.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.app_widgets.xml

PRODUCT_SOONG_NAMESPACES += external/mesa3d
