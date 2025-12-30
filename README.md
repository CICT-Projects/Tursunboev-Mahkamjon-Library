# Система учета книг - Инструкция по запуску

## 📋 Описание проекта

Полнофункциональное веб-приложение для управления библиотекой с поддержкой книг и авторов.

**Backend:** C# .NET 10 Web API с Entity Framework Core + SQLite  
**Frontend:** React с Vite

## 🚀 Быстрый старт

### Требования
- .NET 10 SDK (для backend)
- Node.js 18+ (для frontend)

### 1. Запуск Backend

```bash
cd backend
dotnet restore
dotnet run
```

Backend запустится на `https://localhost:5000`

**При первом запуске:**
- Автоматически создается база данных SQLite (`app.db`)
- Создаются таблицы `Books` и `Authors`

### 2. Запуск Frontend

В отдельном терминале:

```bash
cd frontend
npm install
npm run dev
```

Frontend будет доступен на `http://localhost:3000`

## 📁 Структура проекта

### Backend (C# .NET 10)

```
backend/
├── Program.cs                 # Конфигурация приложения и EF Core
├── AppDbContext.cs           # Entity Framework Context
├── appsettings.json          # Настройки приложения
├── backend.csproj            # Зависимости проекта
├── Models/
│   ├── Book.cs              # Модель книги
│   └── Author.cs            # Модель автора
└── Controllers/
    ├── BooksController.cs   # API для управления книгами
    └── AuthorsController.cs # API для управления авторами
```

### Frontend (React + Vite)

```
frontend/
├── index.html               # HTML точка входа
├── package.json             # Зависимости проекта
├── vite.config.js           # Конфиг Vite
├── src/
│   ├── main.jsx            # React точка входа
│   ├── App.jsx             # Главный компонент
│   ├── App.css             # Стили приложения
│   ├── index.css           # Глобальные стили
│   └── components/
│       ├── Books.jsx       # Компонент управления книгами
│       └── Authors.jsx     # Компонент управления авторами
```

## 🔌 API Endpoints

### Books
- `GET /api/books` - Получить все книги
- `GET /api/books/{id}` - Получить книгу по ID
- `POST /api/books` - Создать новую книгу
- `DELETE /api/books/{id}` - Удалить книгу

### Authors
- `GET /api/authors` - Получить всех авторов
- `GET /api/authors/{id}` - Получить автора по ID
- `POST /api/authors` - Создать нового автора
- `DELETE /api/authors/{id}` - Удалить автора

## 📝 Примеры запросов

### Добавить книгу
```bash
curl -X POST http://localhost:5000/api/books \
  -H "Content-Type: application/json" \
  -d '{"title":"1984","year":1949}'
```

### Добавить автора
```bash
curl -X POST http://localhost:5000/api/authors \
  -H "Content-Type: application/json" \
  -d '{"name":"George Orwell","country":"United Kingdom"}'
```

## 🎨 Функциональность

### Компонент Books
- ✅ Отображение списка всех книг
- ✅ Добавление новой книги (название и год)
- ✅ Удаление книги
- ✅ Синхронизация с API в реальном времени

### Компонент Authors
- ✅ Отображение списка всех авторов
- ✅ Добавление нового автора (имя и страна)
- ✅ Удаление автора
- ✅ Синхронизация с API в реальном времени

### Дополнительные возможности
- ✅ Отзывчивый дизайн (мобильная адаптация)
- ✅ Обработка ошибок и валидация
- ✅ CORS включен для кроссдоменных запросов
- ✅ SQLite база данных автоматически создается при старте

## 🔧 Технологический стек

### Backend
- .NET 10 Web API
- Entity Framework Core 10
- SQLite
- CORS поддержка

### Frontend
- React 19
- Vite
- Fetch API
- CSS3 Grid/Flexbox

## 📚 База данных

### Таблица Books
| Поле | Тип | Описание |
|------|-----|---------|
| Id | int | Первичный ключ |
| Title | string | Название книги |
| Year | int | Год издания |

### Таблица Authors
| Поле | Тип | Описание |
|------|-----|---------|
| Id | int | Первичный ключ |
| Name | string | Имя автора |
| Country | string | Страна происхождения |

## 🐛 Устранение проблем

### Ошибка подключения к API
- Убедитесь, что backend запущен на `https://localhost:5000`
- Проверьте, что CORS включен в Program.cs

### Ошибка базы данных
- Удалите файл `app.db` и перезапустите backend
- База данных будет пересоздана автоматически

### Frontend не загружается
- Убедитесь, что `npm install` выполнен
- Проверьте, что порт 3000 свободен

## 📞 Контакты и поддержка

Проект готов к использованию. Все зависимости установлены, база данных создается автоматически.
