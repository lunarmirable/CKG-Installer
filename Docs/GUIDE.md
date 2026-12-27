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
├── [Tapas]windows_install_and_format_data .bat
├── [Topaz]windows_install_and_format_data .bat
└── customize.sh
```
---

# 2. Make it work
