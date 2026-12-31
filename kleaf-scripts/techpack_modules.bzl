# SPDX-License-Identifier: GPL-2.0-only
load("@rules_pkg//pkg:install.bzl", "pkg_install")
load("@rules_pkg//pkg:mappings.bzl", "pkg_files", "strip_prefix")
load(":soc_repo_path.bzl", "SOC_MODULES_REPO_PATH")

def define_techpack_modules(target, msm_target, variant):
    if msm_target != "kalama":
        return []

    techpack_targets = [
        "//{}/qcom/opensource/mmrm-driver:{}_mmrm_driver".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/mm-drivers/sync_fence:{}_sync_fence".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/mm-drivers/hw_fence:{}_msm_hw_fence".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/mm-drivers/msm_ext_display:{}_msm_ext_display".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/securemsm-kernel:{}_smcinvoke_dlkm".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/securemsm-kernel:{}_qseecom_dlkm".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/securemsm-kernel:{}_hdcp_qseecom_dlkm".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/graphics-kernel:{}_msm_kgsl".format(SOC_MODULES_REPO_PATH, target),
        "//{}/qcom/opensource/display-drivers:{}_msm_drm".format(SOC_MODULES_REPO_PATH, target),
        "//{}/xiaomi/touch:{}_xiaomi-touch".format(SOC_MODULES_REPO_PATH, target),
        "//{}/xiaomi/touch:{}_fts_touch_spi".format(SOC_MODULES_REPO_PATH, target),
        "//{}/xiaomi/fingerprint:{}_goodix_fod".format(SOC_MODULES_REPO_PATH, target),
        "//{}/st/opensource/driver:{}_stm_nfc_i2c".format(SOC_MODULES_REPO_PATH, target),
        "//{}/st/opensource/se-gpio:{}_stm_st54se_gpio".format(SOC_MODULES_REPO_PATH, target),
        "//{}/xiaomi/regulator:{}_qcom_pm8008-regulator".format(SOC_MODULES_REPO_PATH, target),
        "//{}/xiaomi/regulator:{}_wl2866d".format(SOC_MODULES_REPO_PATH, target),
    ]

    pkg_files(
        name = "{}_all_vendor_module_dist_files".format(target),
        srcs = techpack_targets,
        strip_prefix = strip_prefix.files_only(),
        visibility = ["//visibility:private"],
    )

    pkg_install(
        name = "{}_all_vendor_module_dist".format(target),
        srcs = [":{}_all_vendor_module_dist_files".format(target)],
        destdir = "out/msm-kernel-{}/techpack".format(target),
    )

    return techpack_targets
