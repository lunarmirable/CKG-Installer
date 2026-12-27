#                                              How to use CKG-Installer

## 1. Directory tree
```text
CKG-Installer-Stable-26122026.zip
├── images/
│   ├── fw/                                   #Add or edit the firmware you want here
│   │   ├── Tapas/
│   │   │   └── flash_fw.sh
│   │   └── Topaz/
│   │       └── flash_fw.sh
│   ├── kernel/                               #Add or edit the kernel you want here
│   │   ├── NoRoot/
│   │   │   ├── EcstasyKernel-V1.2.zip
│   │   │   └── README.txt
│   │   ├── WithRoot/
│   │   │   ├── README.txt
│   │   │   └── Zepharo_R10.zip
│   │   └── flash_kernel.sh
│   └── OS/                                   #Add the cust and super .img you want here
│       └── flash_os.sh
├── META-INF/
│   └── com/
│       └── google/
│           └── android/
│               ├── aroma/
│               │   ├── icons/
│               │   ├── langs/
│               │   ├── splash/
│               │   │   └── CKG_Splash.png
│               │   ├── themes/
│               │   ├── ttf/
│               │   ├── changelog.txt
│               │   ├── license.txt
│               │   └── sample.png
│               ├── bin/
│               │   ├── windows/
│               │   ├── aroma_installer-arm32
│               │   ├── aroma_installer-arm64
│               │   ├── busybox-arm32
│               │   └── busybox-arm64
│               ├── aroma-config
│               ├── update-binary
│               ├── update-binary-installer
│               └── updater-script
├── [Tapas]windows_install_and_format_data .bat #Fastboot flasher for tapas variant
├── [Topaz]windows_install_and_format_data .bat #Fastboot flasher for topaz variant
└── customize.sh
```
---

# 2. Make it work
## 2.1 Add your Rom info
  - Navigate to /CKG-Installer-Stable-26122026/META-INF/com/google/android/aroma-config—this file contains the installer's configuration. Open it with a text editor, locate the section labeled "#-- Change ROM information," and update the details regarding the ROM you are building.
  - Edit the "changelog.txt" file located in the "aroma" directory to document the changes you have made to your build.
## Example :
  ```text
    "• <b>Rom Information (CKG-Target)</b>\n" +
    "   |--ROM name: Project-Infinity X\n" +
    "   |--Android Version: 17 SDK37\n" +
    "   |--Version: v4.3-Unofficial\n" +
    "   |--Device: Topaz/Tapas\n" +
    "   |--Maintainer: Lyco-@Liieko\n" +
    "   |--Build date: 21-12-2026\n" +
    "   Donate: -----\n\n" +
```
## 2.2 Add or rename your FW
 - Still in "aroma-config" go to "CKG Setup Wizard - Page 1: FW Selection", To add or rename firmware variants, add/edit items below and ensure matching folders exist under images/fw/``<VariantName>``/
## Example :
  ```text
selectbox(
    "FW Selection",
    "Select the firmware version for your device variant.",
    "@apps",
    "fw.prop",
    "Firmware Variant", "", 2,
    "Tapas-OS2.0.207", "Flash firmware images from images/fw/Tapas", 1,
    "Topaz-OS2.0.206", "Flash firmware images from images/fw/Topaz", 0
);
```
The .img files that you need to place in the 'fw' directory are as follows: ``abl.img``, ``bluetooth.img``, ``devcfg.img``, ``dsp.img``, ``dtbo.img``, ``featenabler.img``, ``hyp.img``, ``imagefv.img``, ``keymaster.img``, ``modem.img``, ``qupfw.img``, ``rpm.img``, ``tz.img``, ``uefisecapp.img``, ``vbmeta.img``, ``vbmeta_system.img``, ``xbl.img``, and ``xbl_config.img``.

## 2.3 Add or rename your kernel
 - Single radio group (selected.1): Default is prioritized & selected by default (index 1). Selecting any No Root or With Root package ,automatically unselects all other options so only ONE AnyKernel3 can be picked.
 To add more AnyKernel3 items:

   1- Place .zip files in images/kernel/NoRoot/ or images/kernel/WithRoot/
      (sorted A-Z = 1, 2, 3... within each folder).

   2- Add item lines inside selectbox below (with flag 0) and add a matching
      `if prop("kernel.prop", "selected.1") == "<N>"` block below for
      kernel_choice.prop (mode=noroot/withroot, index=1/2/...) & kernel_label.
 Note: boot.img (+ other .img in images/kernel/) is always flashed first.

Please place the following .img files in "images/kernel/": ``boot.img``, ``init_boot.img``, and ``vendor_boot.img``.

For more details, please refer to `aroma-config` and the `README.md` files located in the kernel directory.
## Example :
  ```text
selectbox(
    "Kernel Selection",
    "Select the kernel version you want to use",
    "@personalize",
    "kernel.prop",
    "Default / Kernel Non Root / Kernel With Root", "", 2,
    "Default (Stock Kernel)",          "Prioritized: Flash boot.img & stock kernel images (images/kernel/)", 1,
    "EcstasyKernel-V1.2",  "EcstasyKernel-V1.2 is a Kernel Non Root",      0,
    "Zepharo_R10","Zepharo_R10_2026-09-14 is a Non/Root kernel",    0
);

writetmpfile("kernel_choice.prop", "mode=default\nindex=1\n");
setvar("kernel_label", "Default - Stock Kernel (images/kernel/boot.img)");

if prop("kernel.prop", "selected.1") == "2" then
    writetmpfile("kernel_choice.prop", "mode=noroot\nindex=1\n");
    setvar("kernel_label", "EcstasyKernel-V1.2 (boot.img + EcstasyKernel-V1.2)");
endif;
if prop("kernel.prop", "selected.1") == "3" then
    writetmpfile("kernel_choice.prop", "mode=withroot\nindex=1\n");
    setvar("kernel_label", "Zepharo_R10 (boot.img + Zepharo_R10)");
endif;selectbox(
    "Kernel Selection",
    "Select the kernel version you want to use",
    "@personalize",
    "kernel.prop",
    "Default / Kernel Non Root / Kernel With Root", "", 2,
    "Default (Stock Kernel)",          "Prioritized: Flash boot.img & stock kernel images (images/kernel/)", 1,
    "EcstasyKernel-V1.2",  "EcstasyKernel-V1.2 is a Kernel Non Root",      0,
    "Zepharo_R10","Zepharo_R10_2026-09-14 is a Non/Root kernel",    0
);

writetmpfile("kernel_choice.prop", "mode=default\nindex=1\n");
setvar("kernel_label", "Default - Stock Kernel (images/kernel/boot.img)");

if prop("kernel.prop", "selected.1") == "2" then
    writetmpfile("kernel_choice.prop", "mode=noroot\nindex=1\n");
    setvar("kernel_label", "EcstasyKernel-V1.2 (boot.img + EcstasyKernel-V1.2)");
endif;
if prop("kernel.prop", "selected.1") == "3" then
    writetmpfile("kernel_choice.prop", "mode=withroot\nindex=1\n");
    setvar("kernel_label", "Zepharo_R10 (boot.img + Zepharo_R10)");
endif;
);
```

## 2.4 Place your Cust.img and Super.img in OS folder
 - Place the ``Cust.img`` and ``Super.img`` files into the ``/images/OS`` directory. Note that if the ``Cust.img`` file is missing, the installer will skip it and proceed to flash only the ``Super.img``; however, the ``Super.img`` file must be present—otherwise, you may encounter a bootloop or get stuck on the OEM logo.

# End
