# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: GPL-2.0-only

load(":configs/kalama_consolidate.bzl", "kalama_consolidate_config")
load(":configs/kalama_perf.bzl", "kalama_perf_config")
load(":kleaf-scripts/android_build.bzl", "define_typical_abl", "define_typical_android_build")
load(":target_variants.bzl", "la_variants")

target_name = "kalama"

def define_kalama():
    for variant in la_variants:
        define_typical_abl(target_name, variant)

    define_typical_android_build(
        name = "kalama",
        consolidate_config = kalama_consolidate_config,
        perf_config = kalama_perf_config,
        consolidate_kwargs = {
            "config_path": "configs/kalama_consolidate.bzl",
        },
        perf_kwargs = {
            "config_path": "configs/kalama_perf.bzl",
        },
    )
