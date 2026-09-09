# SPDX-License-Identifier: GPL-2.0-only
load("@rules_pkg//pkg:install.bzl", "pkg_install")
load("@rules_pkg//pkg:mappings.bzl", "pkg_files", "strip_prefix")
load(":soc_repo_path.bzl", "SOC_MODULES_REPO_PATH")

def define_techpack_modules(target, msm_target, variant):
    if msm_target != "kalama":
        return []

    techpack_targets = []

    if not techpack_targets:
        return []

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
