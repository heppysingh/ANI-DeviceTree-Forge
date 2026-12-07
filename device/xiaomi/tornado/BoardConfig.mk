DEVICE_PATH := device/xiaomi/tornado

# Minimal manifest compatibility
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic


# Platform & Bootloader
TARGET_BOARD_PLATFORM := mt6835
TARGET_BOOTLOADER_BOARD_NAME := tornado
TARGET_NO_BOOTLOADER := true

# Kernel & Boot Image Header
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
TARGET_NO_KERNEL := true
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
AB_OTA_UPDATER := true
BOARD_USES_METADATA_PARTITION := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 9663676416
BOARD_SUPER_PARTITION_GROUPS := mediatek_dynamic_partitions
BOARD_MEDIATEK_DYNAMIC_PARTITIONS_SIZE := 9648996352
BOARD_MEDIATEK_DYNAMIC_PARTITIONS_PARTITION_LIST := odm odm_dlkm product system system_dlkm system_ext vendor vendor_dlkm

# Verified Boot
BOARD_AVB_ENABLE := true

# Recovery fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# === ANI-DeviceTree-Forge Live Patches ===
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1600
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_FASTBOOTD := true
TW_NO_SCREEN_BLANK := true
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
PLATFORM_SECURITY_PATCH := 2026-11-01
VENDOR_SECURITY_PATCH := 2026-11-01
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 4095
TW_DEFAULT_BRIGHTNESS := 2047
TW_LOAD_VENDOR_MODULES := "backlight_cooling.ko board_id.ko btif_drv.ko ccci_util_lib.ko charger_cooling.ko connadp.ko gz_trusty_mod.ko lct_tp.ko mtk-afe-external.ko mtk_battery_oc_throttling.ko mtk_bp_thl.ko mtk_ioctl_touch_boost.ko mtk_low_battery_throttling.ko mtk-mbox.ko mtk_mdpm.ko mtk_perf_ioctl.ko nxp_i2c.ko pmic_temp.ko rps_perf.ko xiaomi_tp.ko ccci_auxadc.ko gz_ipc_mod.ko mtk_dynamic_loading_throttling.ko mtk_rpmsg_mbox.ko touch_boost.ko ccmni.ko mtk_u_ether.ko gz_tz_system.ko mtk_pbm.ko mtk_tinysys_ipi.ko mtk_usb_f_rndis.ko cmdq-sec-drv.ko trusted_mem.ko ccci_md_all.ko flashlight.ko scp.ko mtk_sec_heap.ko c2k_usb.ko mddp.ko mtk-pmic-oc-debug.ko wmt_drv.ko flashlights-ocp81378.ko focaltech_spi.ko nt36528a_spi.ko mtk_disp_sec.ko c2k_usb_f_via_atc.ko c2k_usb_f_via_ets.ko wmt_chrdev_wifi.ko wlan_drv_gen4m_6835.ko"
AB_OTA_UPDATER := true
ENABLE_VIRTUAL_AB := true
