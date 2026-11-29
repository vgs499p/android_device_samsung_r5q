# Device tree for the Samsung Galaxy S10 Lite (r5q, SM-G770F)

**Unofficial, early draft, never built or booted.** It is not made, endorsed or
supported by the LineageOS project.

Target: LineageOS 24.0, on top of the unofficial sm8150-common tree of the
[gts6l port](https://github.com/gts6l-unofficial-lineage) (Galaxy Tab S6, same
Snapdragon 855 platform). Device facts come from the lineage-18.1
[sm8150-samsung r5q tree](https://github.com/sm8150-samsung/android_device_samsung_r5q).

## How r5q differs from gts6l

| | gts6l (Tab S6) | r5q (S10 Lite) |
|---|---|---|
| Launch Android | 9 | 10 |
| Dynamic partitions | Inside the stock SYSTEM partition | Real `super` partition |
| Boot image | Header v1, `Image-dtb` | Header v2, separate DTB |
| Metadata partition | `omr` | `metadata` |
| Stock firmware (blob source) | T865XXU6DXE1, vendor Android 11 | G770FXXS9HXA1, Android 13 with an Android 11 vendor |
| Form factor | Tablet with S Pen | Phone |

The common tree needs a small change for this: the super layout, tablet hardware
features and S Pen packages are gated (`TARGET_SAMSUNG_HAS_SUPER_PARTITION`,
`TARGET_IS_TABLET`).

## Open work

`TODO(firmware)` and `TODO(device)` comments mark every value that still has to be
checked. In order:

1. **Vendor blobs.** `proprietary-files.txt` is still empty. 295 of the 323 common
   entries exist in the r5q vendor image; the 28 that do not (CAS service, sensor
   configs, `sec_nvm`, `libqmiextservices`) are r5q- or gts6l-specific. The r5q list
   (camera, fingerprint, audio, sensor configs, CAS) has to be built from the
   dependency closure of the stock HALs.
2. **Boot image.** Done: header v2, offsets and `--board` from the stock boot.img.
3. **Kernel.** The gts6l sm8150 kernel (4.14.357, LineageOS backports) with the
   r5q DTS overlays, Spectra camera driver and defconfig from Samsung's SM-G770F
   source, on branch `lineage-24.0-r5q`. Every r5q driver option already exists in
   that tree.
4. **Stock values.** Security patch, build fingerprint, density and fstab are done.
   Still open: fingerprint sensor location and the partition sizes from the
   phone's own PIT.
5. **Device testing.** Everything on hardware, once the phone is available.

## Licence

Apache License 2.0 (`LICENSE`).
