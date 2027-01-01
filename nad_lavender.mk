$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_p.mk)

$(call inherit-product, vendor/nusantara/config/common_full_phone.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := lavender
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_NAME := nad_lavender
PRODUCT_MODEL := Redmi Note 7

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
TARGET_VENDOR_PRODUCT_NAME := lavender
TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/nusantara/signing/keys/releasekey
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.debuggable=0 \
    ro.secure=1 \
    ro.adb.secure=1 \
    service.adb.root=0 \
    ro.oem_unlock_supported=0 \
    sys.oem_unlock_allowed=0 \
    ro.bootimage.build.fingerprint=xiaomi/lavender/lavender:10/QKQ1.190910.002/V12.5.3.0.QFGMIXM:user/release-keys \
    ro.telephony.default_network=22,22 \
    ro.telephony.iwlan_operation_mode=legacy \
    telephony.lteOnCdmaDevice=1 \
    persist.vendor.dpm.feature=1 \
    ro.com.android.dataroaming=false

# Stock Xiaomi Redmi Note 7 (lavender) Global Android 10 certified build identity
PRODUCT_SYSTEM_NAME := lavender
PRODUCT_SYSTEM_DEVICE := lavender
BUILD_FINGERPRINT := xiaomi/lavender/lavender:10/QKQ1.190910.002/V12.5.3.0.QFGMIXM:user/release-keys
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME="lavender" \
    TARGET_DEVICE="lavender" \
    TARGET_BUILD_FLAVOR="lavender-user" \
    BUILD_ID="QKQ1.190910.002" \
    BUILD_DISPLAY_ID="QKQ1.190910.002" \
    BUILD_NUMBER="V12.5.3.0.QFGMIXM" \
    BUILD_USERNAME="builder" \
    BUILD_HOSTNAME="c3-miui-ota-bd12.bj" \
    PRIVATE_BUILD_DESC="lavender-user 10 QKQ1.190910.002 V12.5.3.0.QFGMIXM release-keys" \
    BUILD_FINGERPRINT="xiaomi/lavender/lavender:10/QKQ1.190910.002/V12.5.3.0.QFGMIXM:user/release-keys"

PRODUCT_PACKAGES += StealthLocation

PRODUCT_PACKAGES += \
    StealthProfiles \
    libandroid_prop_compat \
    sys_cfg_ctl \
    sys_cfg_sync \
    sys_fs_ctl \
    privapp-permissions-stealth.xml \
    stealth_devices.db \
    LatinIMEGooglePrebuilt

# Offline charging animation (Pixel animated battery + AOSP fallback)
USE_PIXEL_CHARGING := true

# Uninstallable first-boot FinaSU manager preload (installed once to /data/app by sys_cfg_sync)
PRODUCT_PACKAGES += finasu_preload.apk
