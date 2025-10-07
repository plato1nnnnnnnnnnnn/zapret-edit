@echo off
REM Скрипт для сборки .exe-файла с помощью PyInstaller на Windows

REM Установить зависимости (только при первом запуске)
REM python -m pip install --upgrade pip
REM pip install -r requirements.txt
REM pip install pyinstaller

REM Собрать .exe
pyinstaller src\main.py --onefile --noconsole

REM Готовый .exe будет в папке dist
pause
