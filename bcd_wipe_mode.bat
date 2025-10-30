@echo off
bcdedit /create {ramdiskoptions} /d "Ramdisk Options"
bcdedit /set {ramdiskoptions} ramdisksdidevice boot
bcdedit /set {ramdiskoptions} ramdisksdipath \boot\boot.sdi
bcdedit /copy {current} /d "WIPE MODE"
:: 手動替換 GUID 並設定
echo 已建立。手動檢查 bcdedit 輸出並調整。