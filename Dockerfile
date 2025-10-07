# Используйте этот Dockerfile для сборки вашего проекта с помощью PyInstaller
# Он гарантирует, что Python собран с поддержкой shared library

FROM python:3.12-slim

WORKDIR /app

# Установить зависимости для PyQt5 и PyInstaller
RUN apt-get update && \
    apt-get install -y build-essential libgl1 && \
    rm -rf /var/lib/apt/lists/*

# Копировать проект
COPY . /app

# Установить Python-зависимости
RUN pip install --upgrade pip && \
    pip install -r requirements.txt && \
    pip install pyinstaller

# Собрать проект (пример, замените на вашу команду)
# RUN pyinstaller src/main.py --onefile

# Для ручного запуска контейнера:
# docker build -t zapret-builder .
# docker run --rm -v $(pwd)/dist:/app/dist zapret-builder bash -c "pyinstaller src/main.py --onefile && cp dist/* /app/dist/"
