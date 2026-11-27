# Этап сборки 

FROM python:3.9-slim-buster as builder

WORKDIR /app

# Обновление всех пакетов и установление необходимых зависимостей

RUN apt-get update && apt-get install -y --no-install-recommends \

build-essential \

# Очищение кэша apt для уменьшения размера образа

&& rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

# Установление python зависимостей

RUN pip install -no-cache-dir -r requirements.txt



# Этап выполнения

FROM python:3.9-slim-buster as runtime 

WORKDIR /app

# Создание непривилегированного пользователя

RUN adduser --system --group appuser
USER appuser

# Копирование установленных зависимостей из этапа сборки

COPY --from=builder /usr/local/lib/python3.9/site-packages /usr/local/lib/python3.9/site-packages
COPY --from=builder /usr/local/bin/gunicorn /usr/local/bin/gunicorn
COPY --from=builder /usr/local/bin/flask /usr/local/bin/flask

# Копирование исходного кода приложения

COPY src/ ./src/

# Открытие порта

EXPOSE 3000

# Запуск приложения через Gunicorn

CMD ["gunicorn", "--bind", "0.0.0.0:3000", "src.app:app"]

