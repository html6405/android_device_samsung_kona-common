# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

ifneq ($(filter n5100 n5110,$(TARGET_DEVICE)),)
include $(CLEAR_VARS)
LOCAL_MODULE := kona_gpsd_compat
LOCAL_MODULE_STEM := gpsd
LOCAL_MODULE_RELATIVE_PATH := kona-gps
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_TARGET_ARCH := arm
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false

_kona_gpsd_input := vendor/samsung/$(TARGET_DEVICE)/proprietary/system/bin/gpsd
_kona_gpsd_patchelf := prebuilts/extract-tools/linux-x86/bin/patchelf-0_18
_kona_gpsd_output := $(call intermediates-dir-for,EXECUTABLES,$(LOCAL_MODULE))/fixed/gpsd
$(_kona_gpsd_output): PRIVATE_PATCHELF := $(_kona_gpsd_patchelf)
$(_kona_gpsd_output): $(_kona_gpsd_input) $(_kona_gpsd_patchelf)
	@mkdir -p $(dir $@)
	cp $< $@
	$(PRIVATE_PATCHELF) --remove-needed libicuuc.so --replace-needed libandroid.so libsensor.so --add-needed libsamsung_symbols.so $@

LOCAL_PREBUILT_MODULE_FILE := $(_kona_gpsd_output)
include $(BUILD_PREBUILT)
endif
