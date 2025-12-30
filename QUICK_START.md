# 🚀 Система учета книг - Быстрый старт

## ⚡ За 2 минуты до запуска

### Шаг 1️⃣ Запустить Backend

```cmd
cd backend
dotnet run
```

**Ожидаемый результат:**
```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: https://localhost:5000
      Now listening on: http://localhost:5001
```

✅ Backend создаст БД автоматически!

---

### Шаг 2️⃣ Запустить Frontend (новый терминал)

```cmd
cd frontend
npm install
npm run dev
```

**Ожидаемый результат:**
```
VITE v7.x.x  ready in xxx ms
➜  Local:   http://localhost:3000/
```

---

## 🎯 Готово!

Откройте http://localhost:3000 в браузере и начните использовать приложение:

✅ Добавлять книги (название + год издания)  
✅ Добавлять авторов (имя + страна)  
✅ Удалять записи  
✅ Видеть обновления в реальном времени  

---

## 📊 Архитектура

| Компонент | Технология | Порт | URL |
|-----------|-----------|------|-----|
| Frontend | React + Vite | 3000 | http://localhost:3000 |
| Backend API | .NET 10 Web API | 5000 | https://localhost:5000 |
| БД | SQLite | - | app.db (в папке backend) |

---

## 🔌 API Endpoints для тестирования

Используйте VS Code REST Client расширение с файлом `backend/backend.http`:

```http
### Получить все книги
GET https://localhost:5000/api/books

### Добавить книгу
POST https://localhost:5000/api/books
Content-Type: application/json

{
  "title": "1984",
  "year": 1949
}

### Получить всех авторов
GET https://localhost:5000/api/authors

### Добавить автора
POST https://localhost:5000/api/authors
Content-Type: application/json

{
  "name": "George Orwell",
  "country": "United Kingdom"
}
```

---

## ❓ Проблемы?

| Проблема | Решение |
|----------|---------|
| Ошибка подключения к БД | Удалите `app.db`, перезапустите backend |
| CORS ошибка | Убедитесь, что backend запущен на 5000 порту |
| Порт 3000/5000 занят | Закройте приложения, использующие эти порты |
| npm команды не работают | Переустановите Node.js, выполните `npm install` |

---

## 📁 Структура проекта

```
Test/
├── backend/              # C# .NET 10 Web API
│   ├── Program.cs
│   ├── AppDbContext.cs
│   ├── Models/
│   │   ├── Book.cs
│   │   └── Author.cs
│   ├── Controllers/
│   │   ├── BooksController.cs
│   │   └── AuthorsController.cs
│   ├── backend.csproj
│   └── appsettings.json
│
└── frontend/             # React + Vite
    ├── src/
    │   ├── App.jsx
    │   ├── components/
    │   │   ├── Books.jsx
    │   │   └── Authors.jsx
    │   ├── App.css
    │   └── main.jsx
    ├── index.html
    ├── package.json
    └── vite.config.js
```

---

## 💡 Особенности

✨ **Функциональность:**
- CRUD операции для книг и авторов
- Реактивный интерфейс React
- REST API с контроллерами
- SQLite БД с автоматическим созданием

🎨 **Дизайн:**
- Отзывчивый UI (мобильная адаптация)
- Градиент фон
- Плавные переходы и анимации
- Интуитивный интерфейс

🔒 **Безопасность:**
- CORS настроен
- Валидация на frontend и backend
- Обработка ошибок

---

**Проект готов к использованию!** 🎉
