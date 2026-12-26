#!/sbin/sh
# Modular Kernel Flasher (images/kernel)
# 1. Always flashes boot.img first, then other .img files (init_boot, vendor_boot, etc.)
# 2. If user selected Kernel No Root or Kernel With Root, flashes the chosen AnyKernel3 ZIP afterward.

KERNEL_DIR="images/kernel"

ui_print "Flashing boot partitions..."

# Step 1: Flash boot.img first (always required before AnyKernel3 or as Default)
flash_ab_partition "$KERNEL_DIR/boot.img" "boot" || return 1
set_progress 0.50

# Step 2: Flash standard secondary boot partitions
flash_ab_partition "$KERNEL_DIR/init_boot.img" "init_boot" || return 1
flash_ab_partition "$KERNEL_DIR/vendor_boot.img" "vendor_boot" || return 1

# Flash any extra .img files manually placed in images/kernel/ (excluding already flashed images)
extra_imgs="$(unzip -l "$ZIPFILE" | sed -n "s|.*\(${KERNEL_DIR}/[^/]*\.img\)$|\1|p" | sort)"
for img_entry in $extra_imgs; do
  img_base="$(basename "$img_entry" .img)"
  case "$img_base" in
    boot|init_boot|vendor_boot) continue ;;
  esac
  flash_ab_partition "$img_entry" "$img_base" || return 1
done

set_progress 0.56

# Step 3: Set boot slot A (slot 0) so AnyKernel3 flashes into _a, then flash selected package
ui_print "Setting active boot slot to A (0)..."
set_active_boot_slot 0
AK3_FORCE_SLOT="_a"

case "$KERNEL_MODE" in
  default)
    ui_print "Kernel selection: Default (stock boot.img kept)."
    ;;
  noroot)
    ak3_list="$(unzip -l "$ZIPFILE" | sed -n "s|.*\(${KERNEL_DIR}/NoRoot/[^/]*\.zip\)$|\1|p" | sort)"
    ak3_target="$(printf '%s\n' "$ak3_list" | sed -n "${KERNEL_INDEX}p")"
    ui_print "Kernel selection: Kernel No Root (#${KERNEL_INDEX})"
    flash_anykernel3_zip "$ak3_target" || return 1
    ;;
  withroot)
    ak3_list="$(unzip -l "$ZIPFILE" | sed -n "s|.*\(${KERNEL_DIR}/WithRoot/[^/]*\.zip\)$|\1|p" | sort)"
    ak3_target="$(printf '%s\n' "$ak3_list" | sed -n "${KERNEL_INDEX}p")"
    ui_print "Kernel selection: Kernel With Root (#${KERNEL_INDEX})"
    flash_anykernel3_zip "$ak3_target" || return 1
    ;;
esac

set_progress 0.65
return 0
