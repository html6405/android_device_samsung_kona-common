#
# Copyright (C) 2012 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

LOCAL_PATH := device/samsung/kona-common
COMMON_PATH := device/samsung/smdk4412-common

# Overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# GT-N5120 uses its verified p8 layout and device-specific vendor image.
ifneq ($(filter lineage_n5100 lineage_n5110 lineage_n5120,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    device/samsung/smdk4412-common/configs/param-logo.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/param.rc \
    device/samsung/smdk4412-common/configs/param-logo.sh:$(TARGET_COPY_OUT_VENDOR)/bin/param.sh \
    device/samsung/kona-common/configs/param-logo-profile.sh:$(TARGET_COPY_OUT_VENDOR)/etc/param-logo-profile.sh
endif

# GT-N5120 gets its independent PARAM payload from n5120-vendor-blobs.mk.
ifneq ($(filter lineage_n5100 lineage_n5110,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    vendor/samsung/kona-common/proprietary/system/vendor/param.lfs:$(TARGET_COPY_OUT_VENDOR)/param.lfs
endif

# Screen density
PRODUCT_AAPT_CONFIG := hdpi
PRODUCT_AAPT_PREF_CONFIG := xhdpi

TARGET_HAS_CAM_FLASH := false

# Init files
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/rootdir/fstab.n51xx:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.smdk4x12 \
	$(LOCAL_PATH)/rootdir/fstab.n51xx:$(TARGET_COPY_OUT_RAMDISK)/fstab.smdk4x12 \
    $(LOCAL_PATH)/rootdir/ueventd.smdk4x12.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc\
    $(LOCAL_PATH)/rootdir/init.target.usb.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.target.usb.rc

# Android 14 HIDL Power HAL wrapper forwards DT2W to the Kona module.
PRODUCT_PACKAGES += power.kona
PRODUCT_VENDOR_PROPERTIES += ro.hardware.power=kona

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/kona-dt2w.rc:vendor/etc/init/kona-dt2w.rc

# Audio
PRODUCT_PACKAGES += \
    tiny_hw

# Media codec declarations are selected once by smdk4412-common.

# Sensors
PRODUCT_PACKAGES += \
    sensors.smdk4x12 \
    libsamsung_symbols

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors.rc:vendor/etc/init/sensors.rc \
    $(LOCAL_PATH)/configs/sensors.sh:vendor/bin/sensors.sh

ifneq ($(TARGET_PRODUCT),lineage_n5120)
# Gps
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/gps.xml:vendor/etc/gps.xml

endif

# Product specific Packages
PRODUCT_PACKAGES += \
    libsecril-client \
    libsecril-client-sap \
    tinyplay

# Camera
PRODUCT_PACKAGES += \
    camera.smdk4x12

# ConsumerIR
PRODUCT_PACKAGES += \
    consumerir.exynos4 \
    android.hardware.ir@1.0-impl \
    android.hardware.ir@1.0-service.samsung

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.consumerir.xml:vendor/etc/permissions/android.hardware.consumerir.xml

# f2fs
PRODUCT_PACKAGES += \
	fsck.f2fs

# Keep the Wi-Fi-only GT-N5110 out of cellular feature discovery.
ifneq ($(filter lineage_n5100 lineage_n5120,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:vendor/etc/permissions/android.hardware.telephony.gsm.xml

PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.ril_class=SamsungExynos4RIL \
    ro.telephony.call_ring.multiple=false \
    ro.telephony.call_ring.delay=3000
endif

# These are the hardware-specific features
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/handheld_core_hardware.xml:vendor/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/tablet_core_hardware.xml:vendor/etc/permissions/tablet_core_hardware.xml

# Reduce dalvik heap size
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapsize=256m \


# Proprietary blobs dependency on libstlport
PRODUCT_PACKAGES +=  libstlport

# Set product characteristic to tablet, needed for some ui elements
PRODUCT_CHARACTERISTICS := tablet

$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

# Map the S7301 wake key while retaining the touchscreen's virtual keys.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sec_touchscreen.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/sec_touchscreen.kl

$(call inherit-product, vendor/samsung/kona-common/kona-vendor.mk)

# Vendor properties
-include $(LOCAL_PATH)/vendor_prop.mk