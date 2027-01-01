# beyond1q: build an ABL-acceptable boot.img through make_boot.py instead of the
# stock mkbootimg path. Samsung's ABL only accepts the recipe format:
#   recipe header (rs=0) + UNCOMPRESSED_IMG(16B) + u32LE(len) + arm64 Image
#   + stock 3-segment DTB table (997113 B).
# make_boot.py's load_kernel() strips any DTB appended by the kernel build
# (Image-dtb) and appends the stock DTB tail, so using $(INSTALLED_KERNEL_TARGET)
# is correct. Wiring this via BOARD_CUSTOM_BOOTIMG_MK makes every packaged
# image (m uwu / m uwu-f / otapackage) carry the bootable boot.img.

BOOT_TOOLS := device/samsung/beyond1q/boot_tools
BOOT_MAKE  := $(BOOT_TOOLS)/make_boot.py
BOOT_HDR   := $(BOOT_TOOLS)/artifacts/recipe_hdr_4096.bin
BOOT_DTB   := $(BOOT_TOOLS)/artifacts/stock_dtb_tail_997113.bin
BOOT_RAMDISK := $(INSTALLED_RAMDISK_TARGET)
BOOT_RAMDISK_ADDR := 0x2000000

ifneq ($(BUILDING_BOOT_IMAGE),)

$(INSTALLED_BOOTIMAGE_TARGET): $(INSTALLED_KERNEL_TARGET) $(BOOT_RAMDISK) $(BOOT_MAKE) $(BOOT_HDR) $(BOOT_DTB)
	$(call pretty,"Target Samsung ABL boot image: $@")
	$(hide) python3 $(BOOT_MAKE) \
	    --header $(BOOT_HDR) \
	    --kernel $(INSTALLED_KERNEL_TARGET) \
	    --dtb-tail $(BOOT_DTB) \
	    --ramdisk $(BOOT_RAMDISK) \
	    --ramdisk-addr $(BOOT_RAMDISK_ADDR) \
	    --out $@ \
	    --os-version 0x18000173
	$(hide) python3 $(BOOT_TOOLS)/inspect_boot.py $@ | sed -n '1,12p'

.PHONY: bootimage-nodeps
bootimage-nodeps: $(INSTALLED_KERNEL_TARGET) $(BOOT_RAMDISK) $(BOOT_MAKE) $(BOOT_HDR) $(BOOT_DTB)
	$(call pretty,"Target Samsung ABL boot image (nodeps): $(INSTALLED_BOOTIMAGE_TARGET)")
	$(hide) python3 $(BOOT_MAKE) \
	    --header $(BOOT_HDR) \
	    --kernel $(INSTALLED_KERNEL_TARGET) \
	    --dtb-tail $(BOOT_DTB) \
	    --ramdisk $(BOOT_RAMDISK) \
	    --ramdisk-addr $(BOOT_RAMDISK_ADDR) \
	    --out $(INSTALLED_BOOTIMAGE_TARGET) \
	    --os-version 0x18000173

endif # BUILDING_BOOT_IMAGE
