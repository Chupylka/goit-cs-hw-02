FROM python:3.10-slim

# Оновлення та встановлення необхідних пакетів
RUN apt-get update && apt-get install -y gcc libpq-dev

# Встановлення робочої директорії
WORKDIR /app

# Копіюємо файли залежностей
COPY requirements.txt .

# Встановлюємо залежності
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо весь проект в контейнер
COPY . .

# Експортуємо порт
EXPOSE 8000

# Команда запуску застосунку (uvicorn)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
