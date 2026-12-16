# SPDX-License-Identifier: Apache-2.0

# Inherit generic AOSP base (32-bit ARMv7)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit LineageOS minimal Wi-Fi tablet configuration
$(call inherit-product, vendor/lineage/config/common_mini_tablet_wifionly.mk)

# Inherit device-specific configuration
$(call inherit-product, device/irulu/crane_bc1003/device.mk)

PRODUCT_NAME := lineage_crane_bc1003
PRODUCT_DEVICE := crane_bc1003
PRODUCT_BRAND := iRULU
PRODUCT_MODEL := AL101
PRODUCT_MANUFACTURER := iRULU
PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-irulu
