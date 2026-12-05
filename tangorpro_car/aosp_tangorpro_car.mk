#
# Copyright 2023 The Android Open-Source Project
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

PRODUCT_PACKAGE_OVERLAYS += device/google_car/tangorpro_car/overlay
# Enable GPS if TANGORPRO_CAR_ENABLE_GPS is set to true
ifneq ($(TANGORPRO_CAR_ENABLE_GPS), true)
PRODUCT_COPY_FILES += device/google_car/tangorpro_car/unavailable_features.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/unavailable_features_tangorpro_car.xml
endif

include device/google_car/tangorpro_car/common_build_flags.mk

$(call inherit-product, device/google_car/common/pre_google_car.mk)
$(call inherit-product, device/google_car/tangorpro_car/device-tangorpro-car.mk)
$(call inherit-product, device/google_car/common/post_google_car.mk)
ifneq ($(PORTRAIT_UI), true)
PRODUCT_PACKAGES += CarSystemUIDewdLandAospRRO
$(call inherit-product, packages/services/Car/car_product/dewd/car_dewd_landscape_common.mk)
endif

# Disable production validation checks to fix build error from tangorpro.scl
PRODUCT_VALIDATION_CHECKS :=

PRODUCT_CHARACTERISTICS := automotive
PRODUCT_RESTRICT_VENDOR_FILES :=
PRODUCT_NAME := aosp_tangorpro_car
PRODUCT_DEVICE := tangorpro
PRODUCT_MODEL := AOSP on Tangorpro
PRODUCT_BRAND := Android
PRODUCT_MANUFACTURER := Google

PRODUCT_BRAND_FOR_ATTESTATION := google
PRODUCT_NAME_FOR_ATTESTATION := tangorpro
PRODUCT_MODEL_FOR_ATTESTATION := Pixel Tablet

# Automotive-specific packages
PRODUCT_PACKAGES += \
    android.hardware.automotive.vehicle@V4-default-service \
    android.hardware.automotive.audiocontrol-service.example \
    Prebuilt_VehicleHalDefaultProperties_JSON \
    GoogleExtServices

PRODUCT_COPY_FILES += \
    device/google_car/tangorpro_car/disable_secretkeeper.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/disable_secretkeeper.rc \
    device/google_car/tangorpro_car/car_audio_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/car_audio_configuration.xml \
    device/google_car/tangorpro_car/NVTCapacitiveTouchScreen.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/NVTCapacitiveTouchScreen.idc \
    device/google_car/tangorpro_car/NVTCapacitivePen.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/NVTCapacitivePen.idc \
    device/google_car/tangorpro_car/USI_Stylus.idc:$(TARGET_COPY_OUT_PRODUCT)/usr/idc/USI_Stylus.idc

# Enable AAOS Dynamic Audio Routing
PRODUCT_PROPERTY_OVERRIDES += \
    ro.car.audio.useDynamicRouting=true \
    ro.car.audio.hw.audiocontrol=true

PRODUCT_PRODUCT_PROPERTIES += \
    persist.sys.disable_rescue=true \
    persist.sys.rescue_level=0 \
    ro.sf.lcd_density=220 \
    ro.surface_flinger.primary_display_orientation=ORIENTATION_270
