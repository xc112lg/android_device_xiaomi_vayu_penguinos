# SPDX-License-Identifier: Apache-2.0

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

$(call inherit-product, device/xiaomi/vayu/device.mk)
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_NAME := aospa_vayu
PRODUCT_DEVICE := vayu
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := POCO
PRODUCT_MODEL := POCO X3 Pro
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
TARGET_BOOT_ANIMATION_RES := 1080

# vayu still uses its downstream 4.14 kernel with the FCM 7 vendor manifest.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_PACKAGES += VayuOffscreenGestureOverlay

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="vayu_global-user 13 RKQ1.200826.002 V14.0.3.0.TJUMIXM release-keys" \
    BuildFingerprint=Xiaomi/vayu_global/vayu:13/RKQ1.200826.002/V14.0.3.0.TJUMIXM:user/release-keys

# Use PenguinOS health interfaces. The vayu product does not use eSIM.
PRODUCT_SOURCE_ROOT_DIRS += \
    -hardware/lineage/interfaces/health \
    -hardware/xiaomi/packages/Euicc \
    -hardware/xiaomi/packages/EsimSwitcher

# Use the PenguinOS definitions for shared Qualcomm modules.
PRODUCT_SOURCE_ROOT_DIRS += \
    -hardware/qcom-caf/common/Android.bp \
    -hardware/qcom-caf/common/fwk-detect \
    -hardware/qcom-caf/common/memtrack

# The device uses the Qualcomm blobs from vendor/xiaomi/vayu.
PRODUCT_SOURCE_ROOT_DIRS += \
    -vendor/qcom/common/vendor \
    -vendor/qcom/opensource/commonsys/fm/helium \
    -vendor/qcom/opensource/commonsys/fm/fm_hci \
    -vendor/aospa/interfaces/qcom/fm/1.0

# Use the device's USB initialization scripts.
PRODUCT_SOURCE_ROOT_DIRS += -vendor/qcom/opensource/usb/etc

PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom/wlan/qcwcn/wpa_supplicant_8_lib \
    hardware/qcom-caf/sm8150 \
    vendor/qcom/opensource/data-ipa-cfg-mgr-legacy \
    vendor/qcom/opensource/display
