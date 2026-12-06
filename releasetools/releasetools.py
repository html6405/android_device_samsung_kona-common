# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

"""Kona OTA images require no device-specific filesystem maintenance.

Keep userdata checks at boot and install complete system and vendor block
images without post-install directory rewrites.
"""
