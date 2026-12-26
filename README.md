# Samsung Galaxy Note 8.0 — N51xx

Shared Kona configuration for unofficial **LineageOS 21 / Android 14**. Each model has its own build and hardware validation.

| Model | Downloads | LOS21 validation |
| --- | --- | --- |
| GT-N5100 | [LOS21 release](https://github.com/html6405/android_device_samsung_n5100/releases/tag/21.0-20261225-n5100) | December 25: SIM cold boot, EDGE data, two-way SMS, Bluetooth and dock calls, sleep and Wi-Fi recovery passed. See the [device changelog](https://github.com/html6405/android_device_samsung_n5100/blob/21.0-20261225-n5100/CHANGELOG.md) for limitations. |
| GT-N5110 | [N5110 LOS21 prerelease](https://github.com/html6405/android_device_samsung_n5110/releases/tag/21.0-20261206-n5110) | DT2W, GPS, camera, Bluetooth media, DeskDock audio and return to speakers tested. The automatic boot logo update was visually confirmed. |
| GT-N5120 | [LOS21 release](https://github.com/html6405/android_device_samsung_n5120/releases/tag/21.0-20261226-n5120) | December 26: LTE data, two-way SMS, calls, analog dock audio, GPS, both cameras and suspend with a SIM passed. **Leave Bluetooth off** due to controller timeouts. See the [device changelog](https://github.com/html6405/android_device_samsung_n5120/blob/21.0-20261226-n5120/CHANGELOG.md) for limitations. |

Select the LineageOS 21 package for your exact model and check the SHA-256 and installation notes in its release. ROM updates do not repartition the device.

The standard LineageOS 21 builds normally fit the original SYSTEM layout. If your chosen Google Apps (GApps) package needs more SYSTEM space, the [Exynos4 repartition tool](https://github.com/html6405/exynos4-repartition/releases/tag/v0.3.0-rc1) is an option for supported device and partition profiles.
