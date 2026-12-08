# ANI-DeviceTree-Forge — Recovery Tree Report (`xiaomi/tornado`)

| Property | Value |
| :--- | :--- |
| **Device** | Redmi 2508CRN2B1 (`tornado`) |
| **Vendor / Platform** | `xiaomi` / `mt6835` |
| **Android / API** | Android 17 (SDK 37, Shipping API 33) |
| **Kernel** | `5.15.194-android13-8-00019-gf4321180a397-ab15212794` (GKI) |
| **Partition Layout** | Virtual A/B / Dynamic (`super`) |
| **Recovery Flavor** | `twrp` (`twrp_tornado`) |
| **Build Target** | `vendorbootimage` |
| **Display** | `720x1600` (`portrait_hdpi`) |
| **Generator Engine** | `ANI Built-in Skeleton + Live Patcher` |
| **Bundled GKI `.ko` Modules** | `49` |

## Safety & Testing Instructions

> **ALWAYS test with `fastboot boot` before permanently flashing!**

```bash
# 1. Boot temporarily without modifying any partition (safe!)
fastboot boot vendorboot.img
```

- **Target Scope:** Boot + Touch + ADB + USB-OTG/SD + Flashing.
- **FBE `/data` Decryption:** Stock `fileencryption=` flags were preserved as comments inside `recovery/root/system/etc/recovery.fstab`. Adding full Android 13–16+ Keymint/Gatekeeper FBE decryption requires matching vendor crypto HAL blobs and is intentionally left as an optional manual post-bringup step so the recovery boots reliably first.
- **GKI `vendor_boot` Caution:** On Android 12–16+ devices where recovery lives inside `vendor_boot`, **never** flash an untested image directly over `vendor_boot_a`/`vendor_boot_b` without keeping a backup of your stock `vendor_boot.img` (already saved inside your ANI dump!).

## Bundled Kernel Modules (`recovery/root/vendor/lib/modules/`)

- `backlight_cooling.ko`
- `board_id.ko`
- `btif_drv.ko`
- `ccci_util_lib.ko`
- `charger_cooling.ko`
- `connadp.ko`
- `gz_trusty_mod.ko`
- `lct_tp.ko`
- `mtk-afe-external.ko`
- `mtk_battery_oc_throttling.ko`
- `mtk_bp_thl.ko`
- `mtk_ioctl_touch_boost.ko`
- `mtk_low_battery_throttling.ko`
- `mtk-mbox.ko`
- `mtk_mdpm.ko`
- `mtk_perf_ioctl.ko`
- `nxp_i2c.ko`
- `pmic_temp.ko`
- `rps_perf.ko`
- `xiaomi_tp.ko`
- `ccci_auxadc.ko`
- `gz_ipc_mod.ko`
- `mtk_dynamic_loading_throttling.ko`
- `mtk_rpmsg_mbox.ko`
- `touch_boost.ko`
- `ccmni.ko`
- `mtk_u_ether.ko`
- `gz_tz_system.ko`
- `mtk_pbm.ko`
- `mtk_tinysys_ipi.ko`
- `mtk_usb_f_rndis.ko`
- `cmdq-sec-drv.ko`
- `trusted_mem.ko`
- `ccci_md_all.ko`
- `flashlight.ko`
- `scp.ko`
- `mtk_sec_heap.ko`
- `c2k_usb.ko`
- `mddp.ko`
- `mtk-pmic-oc-debug.ko`
- `wmt_drv.ko`
- `flashlights-ocp81378.ko`
- `focaltech_spi.ko`
- `nt36528a_spi.ko`
- `mtk_disp_sec.ko`
- `c2k_usb_f_via_atc.ko`
- `c2k_usb_f_via_ets.ko`
- `wmt_chrdev_wifi.ko`
- `wlan_drv_gen4m_6835.ko`
