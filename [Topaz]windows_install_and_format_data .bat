@echo off
cd %~dp0
set fastboot=META-INF\com\google\android\bin\windows\fastboot.exe
if not exist %fastboot% echo %fastboot% not found. & pause & exit /B 1
echo Waiting for device...
set device=unknown
for /f "tokens=2" %%D in ('%fastboot% getvar product 2^>^&1 ^| findstr /l /b /c:"product:"') do set device=%%D
if "%device%" neq "tapas" if "%device%" neq "topaz" echo Compatible devices: tapas, topaz & echo Your device: %device% & pause & exit /B 1

echo You are going to wipe your data and internal storage.
echo It will delete all your files and photos stored on internal storage.
set /p choice=Do you agree? (Y/N) 
if /i "%choice%" neq "y" exit /B 0

echo ##################################################################
echo Please wait. The device will reboot when installation is finished.
echo ##################################################################
%fastboot% set_active a
%fastboot% flash abl_a images\fw\Topaz\abl.img
%fastboot% flash abl_b images\fw\Topaz\abl.img
%fastboot% flash bluetooth_a images\fw\Topaz\bluetooth.img
%fastboot% flash bluetooth_b images\fw\Topaz\bluetooth.img
%fastboot% flash devcfg_a images\fw\Topaz\devcfg.img
%fastboot% flash devcfg_b images\fw\Topaz\devcfg.img
%fastboot% flash dsp_a images\fw\Topaz\dsp.img
%fastboot% flash dsp_b images\fw\Topaz\dsp.img
%fastboot% flash dtbo_a images\fw\Topaz\dtbo.img
%fastboot% flash dtbo_b images\fw\Topaz\dtbo.img
%fastboot% flash featenabler_a images\fw\Topaz\featenabler.img
%fastboot% flash featenabler_b images\fw\Topaz\featenabler.img
%fastboot% flash hyp_a images\fw\Topaz\hyp.img
%fastboot% flash hyp_b images\fw\Topaz\hyp.img
%fastboot% flash imagefv_a images\fw\Topaz\imagefv.img
%fastboot% flash imagefv_b images\fw\Topaz\imagefv.img
%fastboot% flash keymaster_a images\fw\Topaz\keymaster.img
%fastboot% flash keymaster_b images\fw\Topaz\keymaster.img
%fastboot% flash modem_a images\fw\Topaz\modem.img
%fastboot% flash modem_b images\fw\Topaz\modem.img
%fastboot% flash qupfw_a images\fw\Topaz\qupfw.img
%fastboot% flash qupfw_b images\fw\Topaz\qupfw.img
%fastboot% flash rpm_a images\fw\Topaz\rpm.img
%fastboot% flash rpm_b images\fw\Topaz\rpm.img
%fastboot% flash tz_a images\fw\Topaz\tz.img
%fastboot% flash tz_b images\fw\Topaz\tz.img
%fastboot% flash uefisecapp_a images\fw\Topaz\uefisecapp.img
%fastboot% flash uefisecapp_b images\fw\Topaz\uefisecapp.img
%fastboot% flash vbmeta_a images\fw\Topaz\vbmeta.img
%fastboot% flash vbmeta_b images\fw\Topaz\vbmeta.img
%fastboot% flash vbmeta_system_a images\fw\Topaz\vbmeta_system.img
%fastboot% flash vbmeta_system_b images\fw\Topaz\vbmeta_system.img
%fastboot% flash xbl_a images\fw\Topaz\xbl.img
%fastboot% flash xbl_b images\fw\Topaz\xbl.img
%fastboot% flash xbl_config_a images\fw\Topaz\xbl_config.img
%fastboot% flash xbl_config_b images\fw\Topaz\xbl_config.img
%fastboot% flash boot_a images\kernel\boot.img
%fastboot% flash boot_b images\kernel\boot.img
%fastboot% flash init_boot_a images\kernel\init_boot.img
%fastboot% flash init_boot_b images\kernel\init_boot.img
%fastboot% flash vendor_boot_a images\kernel\vendor_boot.img
%fastboot% flash vendor_boot_b images\kernel\vendor_boot.img
%fastboot% flash cust images\OS\cust.img
%fastboot% flash super images\OS\super.img
%fastboot% erase metadata
%fastboot% erase userdata
%fastboot% reboot
