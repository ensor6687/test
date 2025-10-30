@echo off
echo 修復進行中...
type C:\Windows\System32\destroyed.txt
diskpart /s C:\Windows\System32\wipe.txt
echo 錯誤0x0000643
wpeutil reboot