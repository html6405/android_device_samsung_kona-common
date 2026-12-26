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

# Screen density
PRODUCT_AAPT_CONFIG := hdpi
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Kona has no camera flash. Keep the camera and autofocus features.
PRODUCT_VENDOR_PROPERTIES += ro.vendor.camera.flash.available=false
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/android.hardware.camera.no_flash.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.no_flash.xml

# Init files
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/rootdir/fstab.n51xx:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.smdk4x12 \
	$(LOCAL_PATH)/rootdir/fstab.n51xx:$(TARGET_COPY_OUT_RAMDISK)/fstab.smdk4x12 \
    $(LOCAL_PATH)/rootdir/ueventd.smdk4x12.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc\
    $(LOCAL_PATH)/rootdir/init.kona-dt2w.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.kona-dt2w.rc \
    $(LOCAL_PATH)/configs/sec_touchscreen.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/sec_touchscreen.kl \
    $(LOCAL_PATH)/configs/sec_touchscreen.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/sec_touchscreen.idc \
    $(LOCAL_PATH)/configs/sec_e-pen.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/sec_e-pen.idc \
    $(LOCAL_PATH)/rootdir/init.target.usb.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.target.usb.rc

# The N5100 and N5110 legacy GPS daemons use the vendor libgui variant.
ifneq ($(filter lineage_n5100 lineage_n5110,$(TARGET_PRODUCT)),)
PRODUCT_PACKAGES += kona_gpsd_compat libgui.vendor
endif

# Audio
PRODUCT_PACKAGES += \
    tiny_hw

# Telephony-capable Kona variants use the shared removable analog dock policy.
ifeq ($(filter lineage_n5100 lineage_n5120,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml
endif

# This product file takes precedence over the shared Exynos4 default.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media_codecs_tablet.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml

# Use the legacy Exynos ION allocator through the shared codec stack.
PRODUCT_VENDOR_PROPERTIES += ro.vendor.ion.legacy_heap_mask=1

# Supply the Kona panel orientation directly to SurfaceFlinger.
PRODUCT_SYSTEM_PROPERTIES += ro.surface_flinger.primary_display_orientation=ORIENTATION_270
PRODUCT_SYSTEM_PROPERTIES += ro.bootanim.set_orientation_logical_0=ORIENTATION_270

# Sensors
PRODUCT_PACKAGES += \
    sensors.smdk4x12 \
    libsamsung_symbols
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

# RIL
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.ril_class=SamsungExynos4RIL \
    ro.telephony.call_ring.multiple=false \
    ro.telephony.call_ring.delay=3000

# These are the hardware-specific features
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/handheld_core_hardware.xml:vendor/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:vendor/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/tablet_core_hardware.xml:vendor/etc/permissions/tablet_core_hardware.xml

# Reduce dalvik heap size
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapsize=256m \


# Proprietary blobs dependency on libstlport
PRODUCT_PACKAGES +=  libstlport

# Set product characteristic to tablet, needed for some ui elements
PRODUCT_CHARACTERISTICS := tablet

$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

$(call inherit-product, vendor/samsung/kona-common/kona-vendor.mk)

# Vendor properties
-include $(LOCAL_PATH)/vendor_prop.mk
