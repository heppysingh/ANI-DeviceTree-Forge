# Inherit from common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/xiaomi/tornado/device.mk)

PRODUCT_DEVICE := tornado
PRODUCT_NAME := twrp_tornado
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 2508CRN2B1
PRODUCT_MANUFACTURER := xiaomi

BUILD_FINGERPRINT := Redmi/tornado_global/tornado:16/BP2A.250605.031.A3/OS3.0.306.0.WPOMIXM:user/release-keys
