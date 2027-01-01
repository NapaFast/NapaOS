# UN1CA SELinux entries removal list
# - Append new type entries to the ENTRIES list
# - Add the EXACT type entry, DO NOT just add a common pattern (eg. "fabriccrypto", "fabriccrypto_exec" and NOT just "fabriccrypto")
# - DO NOT add the API version at the end of the entry (eg. "fabriccrypto" and NOT "fabriccrypto_30_0")
# - DO NOT add any parenthesis or statements (eg. "fabriccrypto" and NOT "expanttypeattribute ... (fabriccrypto)")
# - DO NOT add unnecessary types or remove the existing ones unless they aren't necessary anymore for all devices

# One UI 8.0 additions
ENTRIES+="
heatmap_default
heatmap_default_exec
"

DUPLICATES+="
init.svc.vendor.wvkprov_server_hal
"

# One UI 7.0 additions
ENTRIES+="
attiqi_app
attiqi_app_data_file
ker_app
kpp_app
kpp_data_file
"

# One UI 6.1.1 additions
ENTRIES+="
hal_dsms_default
hal_dsms_default_exec
proc_compaction_proactiveness
sbauth
sbauth_exec
"

# One UI 5.1.1 additions
ENTRIES+="
audiomirroring
audiomirroring_exec
audiomirroring_service
fabriccrypto
fabriccrypto_exec
fabriccrypto_data_file
hal_dsms_service
uwb_regulation_skip_prop
"

# [
GET_SYSTEM_EXT()
{
    if $TARGET_OS_BUILD_SYSTEM_EXT_PARTITION; then
        echo "system_ext"
    else
        echo "system/system/system_ext"
    fi
}

CIL_NAME="$(head -n 1 "$WORK_DIR/vendor/etc/selinux/plat_sepolicy_vers.txt")"

# Backport legacy SELinux mapping (e.g. 30.0.cil) dropped in Android 17+
if [ ! -f "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping/$CIL_NAME.cil" ] ||         [ ! -f "$WORK_DIR/system/system/etc/selinux/mapping/$CIL_NAME.cil" ]; then
    PATCHED=true
    TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
    LOG "- Synthesizing missing SELinux $CIL_NAME mapping files for Android 17+"
    python3 - "$WORK_DIR" "$FW_DIR/$TARGET_FIRMWARE_PATH" "$(GET_SYSTEM_EXT)" "$CIL_NAME" <<'PYSE'
import re, os, sys

work, tgt, sysext_rel, cil_ver = sys.argv[1:5]
ver_u = cil_ver.replace(".", "_")

plat_cil = open(f"{work}/system/system/etc/selinux/plat_sepolicy.cil").read()
se_cil   = open(f"{work}/{sysext_rel}/etc/selinux/system_ext_sepolicy.cil").read()
prod_cil = open(f"{work}/product/etc/selinux/product_sepolicy.cil").read()
vpub_cil = open(f"{work}/vendor/etc/selinux/plat_pub_versioned.cil").read()
vend_cil = open(f"{work}/vendor/etc/selinux/vendor_sepolicy.cil").read()

all_base = plat_cil + se_cil + prod_cil
base_types = set(re.findall(r'\(type\s+([^\s\)]+)\)', all_base))
base_attrs = set(re.findall(r'\(typeattribute\s+([^\s\)]+)\)', all_base))
vend_types = set(re.findall(r'\(type\s+([^\s\)]+)\)', vpub_cil + vend_cil))
vend_attrs = set(re.findall(r'\(typeattribute\s+([^\s\)]+)\)', vpub_cil + vend_cil))

decl_attrs = set(base_attrs) | set(vend_attrs)
decl_types = set(base_types) | set(vend_types)
valid = base_types | base_attrs | vend_types | vend_attrs

def sanitize_cil(src_text):
    out_lines = []
    for line in src_text.splitlines():
        s = line.strip()
        if not s or s.startswith(";"):
            out_lines.append(line)
            continue
        m = re.match(r'^\(typeattribute\s+([^\s\)]+)\)$', s)
        if m:
            a = m.group(1)
            if a in decl_attrs or a in decl_types:
                continue
            decl_attrs.add(a)
            out_lines.append(line)
            continue
        m = re.match(r'^\(type\s+([^\s\)]+)\)$', s)
        if m:
            t = m.group(1)
            if t in decl_types or t in decl_attrs:
                continue
            decl_types.add(t)
            out_lines.append(line)
            continue
        m = re.match(r'^\(expandtypeattribute\s+\(([^\)]+)\)\s+\w+\)$', s)
        if m:
            a = m.group(1).strip()
            if a not in decl_attrs:
                continue
            out_lines.append(line)
            continue
        m = re.match(r'^\(typeattributeset\s+([^\s\)]+)\s+\(([^\)]+)\)\)$', s)
        if m:
            lhs, rhs = m.group(1), m.group(2)
            if "(" not in rhs:
                toks = [t for t in rhs.split() if (t in valid or t in decl_attrs or t in decl_types)]
                if not toks or (lhs not in decl_attrs and lhs not in valid):
                    continue
                out_lines.append(f"(typeattributeset {lhs} ({' '.join(toks)}))")
                continue
        out_lines.append(line)
    return "\n".join(out_lines) + "\n"

def merge_31_and_tgt(p31, ptgt):
    t31 = open(p31).read().replace("_31_0", f"_{ver_u}") if os.path.exists(p31) else ""
    tt = open(ptgt).read() if os.path.exists(ptgt) else ""
    return sanitize_cil(t31 + "\n; --- Target compat ---\n" + tt)

pairs = [
    (f"{work}/system/system/etc/selinux/mapping/{cil_ver}.cil",
     f"{work}/system/system/etc/selinux/mapping/31.0.cil",
     f"{tgt}/system/system/etc/selinux/mapping/{cil_ver}.cil"),
    (f"{work}/system/system/etc/selinux/mapping/{cil_ver}.compat.cil",
     f"{work}/system/system/etc/selinux/mapping/31.0.compat.cil",
     f"{tgt}/system/system/etc/selinux/mapping/{cil_ver}.compat.cil"),
    (f"{work}/{sysext_rel}/etc/selinux/mapping/{cil_ver}.cil",
     f"{work}/{sysext_rel}/etc/selinux/mapping/31.0.cil",
     f"{tgt}/{sysext_rel}/etc/selinux/mapping/{cil_ver}.cil"),
    (f"{work}/{sysext_rel}/etc/selinux/mapping/{cil_ver}.compat.cil",
     f"{work}/{sysext_rel}/etc/selinux/mapping/31.0.compat.cil",
     f"{tgt}/{sysext_rel}/etc/selinux/mapping/{cil_ver}.compat.cil"),
    (f"{work}/product/etc/selinux/mapping/{cil_ver}.cil",
     f"{work}/product/etc/selinux/mapping/31.0.cil",
     f"{tgt}/product/etc/selinux/mapping/{cil_ver}.cil"),
]
for dst, p31, ptgt in pairs:
    if not os.path.exists(dst):
        open(dst, "w").write(merge_31_and_tgt(p31, ptgt))
        print(f"Generated {dst}")
PYSE
    SET_METADATA "system" "system/etc/selinux/mapping/$CIL_NAME.cil" 0 0 644 "u:object_r:system_file:s0"
    SET_METADATA "system" "system/etc/selinux/mapping/$CIL_NAME.compat.cil" 0 0 644 "u:object_r:system_file:s0"
    if $TARGET_OS_BUILD_SYSTEM_EXT_PARTITION; then
        SET_METADATA "system_ext" "etc/selinux/mapping/$CIL_NAME.cil" 0 0 644 "u:object_r:system_file:s0"
        SET_METADATA "system_ext" "etc/selinux/mapping/$CIL_NAME.compat.cil" 0 0 644 "u:object_r:system_file:s0"
    else
        SET_METADATA "system" "system/system_ext/etc/selinux/mapping/$CIL_NAME.cil" 0 0 644 "u:object_r:system_file:s0"
        SET_METADATA "system" "system/system_ext/etc/selinux/mapping/$CIL_NAME.compat.cil" 0 0 644 "u:object_r:system_file:s0"
    fi
    SET_METADATA "product" "etc/selinux/mapping/$CIL_NAME.cil" 0 0 644 "u:object_r:system_file:s0"
    unset TARGET_FIRMWARE_PATH
fi

# Strip kernel 6.13+ netlink_xperm policycap & nlmsg xperms on legacy kernels (pre-API 35)
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ] && grep -q "netlink_xperm" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    PATCHED=true
    LOG "- Removing unsupported netlink_xperm policycap & nlmsg xperm rules for legacy kernel"
    sed -i '/(policycap netlink_xperm)/d' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
    python3 - "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/system_ext_sepolicy.cil" "$WORK_DIR/product/etc/selinux/product_sepolicy.cil" <<'PYNL'
import sys
for path in sys.argv[1:]:
    lines = open(path).readlines()
    new_lines = [l for l in lines if not (("nlmsg" in l) and l.lstrip().startswith(("(allowx ", "(neverallowx ", "(dontauditx ", "(auditallowx ", "(permissionx ")))]
    if len(new_lines) != len(lines):
        open(path, "w").writelines(new_lines)
        print(f"Stripped {len(lines)-len(new_lines)} nlmsg xperm lines from {path}")
PYNL
fi
PATCHED=false
VENDOR_API_LIST="$(find "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping" -type f -printf "%f\n" | \
                    sed '/.compat./d' | sed 's/.cil//' | sed 's/\./_/' | sort)"
# ]

for e in $ENTRIES; do
    if grep -q -F "($e)" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping/$CIL_NAME.cil" || \
         grep -q -F "${e}_${CIL_NAME//./_}" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping/$CIL_NAME.cil"; then
        # the problematic entry is currently present in system_ext, check if we need to remove it
        if ! grep -q -F "(type $e)" "$WORK_DIR/vendor/etc/selinux/plat_pub_versioned.cil"; then
            PATCHED=true
            # the problematic entry is not supported by the target device
            LOG "- \"$e\" SELinux entry not supported. Removing"
            sed -i "/($e)/d" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping/$CIL_NAME.cil"
            for a in $VENDOR_API_LIST; do
                sed -i "/${e}_${a}/d" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/mapping/$CIL_NAME.cil"
            done
            if grep -q "genfscon.*$e" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/system_ext_sepolicy.cil"; then
                sed -i "/genfscon.*$e/d" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/system_ext_sepolicy.cil"
            fi
            if grep -q "genfscon.*$e" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
                sed -i "/genfscon.*$e/d" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
            fi
        fi
    fi
done

for e in $DUPLICATES; do
    if grep -q "^$e.*" "$WORK_DIR/$(GET_SYSTEM_EXT)/etc/selinux/system_ext_property_contexts"; then
        # the problematic entry is currently present in system_ext, check if we need to remove it
        if grep -q "^$e.*" "$WORK_DIR/vendor/etc/selinux/vendor_property_contexts"; then
            PATCHED=true
            # the problematic entry is found in target vendor
            LOG "- \"$e\" SELinux duplicate entry found. Removing"
            sed -i "s/^$e/#SEC_DUPLICATE: $e/g" "$WORK_DIR/vendor/etc/selinux/vendor_property_contexts"
        fi
    fi
done

if ! $PATCHED; then
    LOG "\033[0;33m! Nothing to do\033[0m"
fi

unset ENTRIES DUPLICATES CIL_NAME PATCHED VENDOR_API_LIST
unset -f GET_SYSTEM_EXT
