#!/bin/bash

# 1. Список вебсайтів
websites=(
  "https://google.com"
  "https://facebook.com"
  "https://twitter.com"
)

# 3. Файл логів
log_file="website_status.log"

# Очищаємо файл логів перед початком
> "$log_file"

# 2. Перевірка доступності
for site in "${websites[@]}"; do
  # Виконуємо curl для отримання HTTP статусу (тільки код)
  status_code=$(curl -o /dev/null -s -w "%{http_code}" "$site")
  
  # 4. Форматування виходу
  if [ "$status_code" -eq 200 ]; then
    echo "<$site> is UP" >> "$log_file"
  else
    echo "<$site> is DOWN" >> "$log_file"
  fi
done

# 5. Вивід інформації
echo "Результати перевірки записано у файл логів: $log_file"
