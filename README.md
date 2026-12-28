# Android Device Tree for OPPO Reno8 T 4G (CPH2481)

SPDX-License-Identifier: Apache-2.0

Adapted from the LineageOS Gigaset GX4 unified device tree
(`Gigaset-dev/android_device_gigaset_GX4-unified`, branch `lineage-22.2`),
which targets the same MediaTek Helio G99 (MT6789) SoC.

## Specs

Basic   | Spec Sheet
-------:|:-------------------------
CPU     | 2x 2.2 GHz Cortex-A76 + 6x 2.0 GHz Cortex-A55 (Helio G99 / MT6789)
GPU     | Mali-G57 MC2
Memory  | 8 GB RAM
Storage | 128 / 256 GB
Display | 6.43" AMOLED, 1080 x 2400, 90 Hz
Battery | 5000 mAh
Shipped Android Version | 13 (upgraded to ColorOS 15 / Android 15)

## Status: WIP port

This tree is a **work-in-progress scaffold** for LineageOS 22.2. It is not a
bootable ROM yet. Remaining work:

- [ ] Extract proprietary blobs from CPH2481 stock firmware/device into
      `vendor/oppo/CPH2481` using `extract-files.sh` (replace the placeholder
      `proprietary-files.txt` and `proprietary-firmware.txt` lists first).
- [ ] Verify partition sizes (`BOARD_SUPER_PARTITION_SIZE`,
      `BOARD_*IMAGE_PARTITION_SIZE`) and `rootdir/etc/fstab.mt6789` against
      stock CPH2481.
- [ ] Integrate OPPO MT6789 kernel (`oppo-source/android_kernel_oppo_mt6789`)
      config/DTB/modules; adjust `TARGET_KERNEL_CONFIG`, `TARGET_KERNEL_DTB`,
      and module load lists.
- [ ] Replace Gigaset-specific overlays, audio/media/perf configs, sepolicy,
      and prop files with CPH2481 stock values.
- [ ] Update `BUILD_FINGERPRINT` / build props in
      `CPH2481/lineage_CPH2481.mk` with the real stock ColorOS fingerprint.
