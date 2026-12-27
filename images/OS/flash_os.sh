#!/sbin/sh
# Modular OS Partition Flasher (images/OS)
# Flashes cust.img (unsparse via package_unsparse_file), super.img (raw stream via package_extract_file), and formats data on Clean Flash

OS_DIR="images/OS"

ui_print "Flashing cust partition..."
package_unsparse_file "$OS_DIR/cust.img" "/dev/block/bootdevice/by-name/cust" || return 1
set_progress 0.72

ui_print "Flashing super partition..."
package_extract_file "$OS_DIR/super.img" "/dev/block/bootdevice/by-name/super" 72 90 || return 1
set_progress 0.90

if [ "${FLASH_MODE:-dirty}" = "clean" ]; then
  ui_print "Clean Flash selected: formatting data..."
  format_userdata_clean || return 1
else
  ui_print "Dirty Flash selected: keeping existing data."
fi
set_progress 0.94

return 0
