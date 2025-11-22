# Використовуємо офіційний Node.js образ
FROM node:18

# Встановлюємо робочу директорію
WORKDIR /app

# Копіюємо package.json та package-lock.json
COPY package*.json ./

# Встановлюємо залежності
RUN npm install

# Копіюємо всі файли проєкту
COPY . .

# Створюємо директорію для кешу
RUN mkdir -p cache

# Відкриваємо порт
EXPOSE 3000

# Запускаємо сервер
CMD ["node", "main.js", "-h", "0.0.0.0", "-p", "3000", "-c", "cache"]
