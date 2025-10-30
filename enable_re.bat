@echo off
reagentc /enable
bcdedit /set {default} recoveryenabled Yes
bcdedit /set {default} bootstatuspolicy displayallfailures
echo Windows  已啟用。