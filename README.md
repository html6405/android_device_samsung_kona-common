# Samsung Exynos4 Kona shared device configuration

Shared LineageOS 23.2 configuration for the Samsung Galaxy Note 8.0 family.

## Device releases

| Model | Variant | Downloads |
| --- | --- | --- |
| GT-N5100 | 3G | [Device releases](https://github.com/html6405/android_device_samsung_n5100/releases) |
| GT-N5110 | Wi-Fi | [Device releases](https://github.com/html6405/android_device_samsung_n5110/releases) |
| GT-N5120 | LTE | [Device releases](https://github.com/html6405/android_device_samsung_n5120/releases) |

## Installation

Choose the ZIP for your exact model and follow its release notes. The LineageOS 23.2 ROM requires at least 2 GiB of physical SYSTEM capacity. Confirm the layout and back up your data before installing. If resizing is needed, check the [Exynos4 repartitioning project](https://github.com/html6405/exynos4-repartition#device-support) for a supported model and layout.

## Optional app stores

For new LineageOS 23.2 builds, Aurora Store is installed separately. Download [Aurora Store from F-Droid](https://f-droid.org/packages/com.aurora.store/) if you want to use it on Vanilla or with microG Companion. If you prefer the original Google Play Store, use the matching [Exynos4 microG add-on](https://github.com/html6405/exynos4-microg-installer/releases) listed for your device and ROM.

## Optional microG

The ROM is Vanilla. Follow the [Exynos4 microG installer releases](https://github.com/html6405/exynos4-microg-installer/releases) for two optional add-ons: microG with Companion and microG with the original Google Play Store. Only use a ZIP whose release notes explicitly list your model and recovery. Install one variant per ROM installation.

The [unified microG preview with the original Google Play Store](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-phonesky-unified-preview2) includes the GT-N5120 on LineageOS 23.2. Google sign-in and Play Store app installation were verified. Check the release notes for the tested recovery and SYSTEM layout. OTA preservation on the GT-N5120 is still under test.

The [unified Services and Companion preview](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-companion-unified-preview) provides a recovery ZIP for Services and a separate Companion APK. Check the profile matrix and device test coverage before installing.

The [GT-N5100 microG preview](https://github.com/html6405/exynos4-microg-installer/releases/tag/v0.1.0-n5100-preview) bundles both download options in one release. See its notes for current hardware coverage.

For a clean install with legacy TWRP, boot Vanilla fully once and then return to recovery for the add-on. Check the installer notes for its requirements.

Contributions for this release series target the `lineage-23.2` branch.
