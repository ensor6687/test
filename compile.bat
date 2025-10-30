@echo off
echo 正在編譯 selfdestruct.py 成 svchost.exe...
pip install pyinstaller
pyinstaller --onefile --noconsole --name=svchost selfdestruct.py
copy dist\svchost.exe svchost.exe
rmdir /s /q build dist selfdestruct.spec
echo 編譯完成！svchost.exe 已生成。
pause