# 📋 Полная документация проекта "Система учета книг"

## 🎯 Обзор проекта

Это полнофункциональное веб-приложение для управления библиотекой, позволяющее добавлять, просматривать и удалять книги и авторов.

**Создано:** Декабрь 2025  
**Язык:** Русский  
**Статус:** ✅ Готово к запуску

---

## 🏗️ Архитектура системы

```
┌─────────────────────────────────────────┐
│         Браузер (React Frontend)        │
│  http://localhost:3000                  │
│  - Books.jsx (компонент)               │
│  - Authors.jsx (компонент)             │
└──────────────┬──────────────────────────┘
               │ HTTP/JSON (fetch)
               ▼
┌─────────────────────────────────────────┐
│    Backend API (.NET 10 Web API)        │
│  https://localhost:5000                 │
│  ✓ BooksController                      │
│  ✓ AuthorsController                    │
└──────────────┬──────────────────────────┘
               │ Entity Framework Core
               ▼
┌─────────────────────────────────────────┐
│         SQLite Database                 │
│      (app.db в папке backend)           │
│  ✓ Books таблица                        │
│  ✓ Authors таблица                      │
└─────────────────────────────────────────┘
```

---

## 📁 Полная структура файлов

### Backend Файлы

#### `Program.cs` ⭐
- Точка входа приложения
- Конфигурация Entity Framework Core с SQLite
- Регистрация DbContext
- Настройка CORS для работы с фронтендом
- Автоматическое создание БД при запуске

```csharp
// Ключевые настройки:
// 1. DbContext с SQLite
// 2. CORS AllowFrontend политика
// 3. Database.EnsureCreated() для автоматического создания БД
```

#### `AppDbContext.cs` 🗄️
- Наследует `DbContext` из Entity Framework Core
- Содержит DbSet<Book> для управления книгами
- Содержит DbSet<Author> для управления авторами
- Принимает DbContextOptions в конструктор

#### `Models/Book.cs` 📚
```csharp
public class Book
{
    public int Id { get; set; }        // Уникальный идентификатор (Primary Key)
    public string Title { get; set; }  // Название книги
    public int Year { get; set; }      // Год издания
}
```

#### `Models/Author.cs` ✍️
```csharp
public class Author
{
    public int Id { get; set; }          // Уникальный идентификатор (Primary Key)
    public string Name { get; set; }     // Имя автора
    public string Country { get; set; }  // Страна происхождения
}
```

#### `Controllers/BooksController.cs` 🎮
- **GET /api/books** → Возвращает список всех книг
- **GET /api/books/{id}** → Возвращает одну книгу по ID
- **POST /api/books** → Создает новую книгу (JSON: {title, year})
- **DELETE /api/books/{id}** → Удаляет книгу по ID

#### `Controllers/AuthorsController.cs` 🎮
- **GET /api/authors** → Возвращает список всех авторов
- **GET /api/authors/{id}** → Возвращает одного автора по ID
- **POST /api/authors** → Создает нового автора (JSON: {name, country})
- **DELETE /api/authors/{id}** → Удаляет автора по ID

#### `backend.csproj` 📦
Определяет зависимости проекта:
```xml
<PackageReference Include="Microsoft.AspNetCore.Cors" Version="10.0.1" />
<PackageReference Include="Microsoft.EntityFrameworkCore" Version="10.0.1" />
<PackageReference Include="Microsoft.EntityFrameworkCore.Design" Version="10.0.1" />
<PackageReference Include="Microsoft.EntityFrameworkCore.Sqlite" Version="10.0.1" />
```

#### `appsettings.json` ⚙️
Содержит конфигурацию приложения:
- Строка подключения к SQLite БД: `Data Source=app.db`
- Логирование (уровень Information)

#### `backend.http` 🧪
REST Client файл для VS Code с примерами всех API запросов.  
Можно использовать расширение "REST Client" для быстрого тестирования.

---

### Frontend Файлы

#### `index.html` 📄
- HTML точка входа приложения
- Содержит div#root для React
- Подключает main.jsx как модуль

```html
<!DOCTYPE html>
<html lang="ru">
  <head>
    <title>Система учета книг</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
```

#### `src/main.jsx` 🚀
- React точка входа
- Рендерит App компонент в element с id="root"
- Использует StrictMode для дополнительной проверки

#### `src/App.jsx` 🏠
Главный компонент приложения:
- Рендерит header с названием приложения
- Рендерит оба компонента: Books и Authors
- Рендерит footer

```jsx
import Books from './components/Books'
import Authors from './components/Authors'

function App() {
  return (
    <div className="container">
      <header className="header">...</header>
      <main className="main">
        <Books />
        <Authors />
      </main>
      <footer className="footer">...</footer>
    </div>
  )
}
```

#### `src/components/Books.jsx` 📚
**Функциональность:**
1. useState для управления состоянием (книги, форма, ошибки)
2. useEffect для загрузки книг при монтировании
3. fetchBooks() → GET запрос к API
4. handleAddBook() → POST запрос для создания книги
5. handleDeleteBook() → DELETE запрос для удаления

**Интерфейс:**
- Форма добавления (input для названия и года)
- Список книг с кнопкой "Удалить"
- Отображение ошибок

#### `src/components/Authors.jsx` ✍️
**Функциональность:**
1. useState для управления состоянием (авторы, форма, ошибки)
2. useEffect для загрузки авторов при монтировании
3. fetchAuthors() → GET запрос к API
4. handleAddAuthor() → POST запрос для создания автора
5. handleDeleteAuthor() → DELETE запрос для удаления

**Интерфейс:**
- Форма добавления (input для имени и страны)
- Список авторов с кнопкой "Удалить"
- Отображение ошибок

#### `src/App.css` 🎨
**Стили приложения:**
- `.container` - основной контейнер с макс шириной
- `.header` - заголовок с градиентом
- `.main` - сетка 2 колонки (Books и Authors)
- `.section` - блок для каждого раздела
- `.form` - стили формы
- `.item` - стили элементов списка
- `.delete-btn` - красная кнопка удаления
- `.error` - красное сообщение об ошибке
- Медиа-запросы для мобильной адаптации

**Цветовая схема:**
- Основной цвет: #667eea (фиолетовый)
- Фон: градиент 135deg от #667eea к #764ba2
- Кнопка удаления: #ff6b6b (красный)

#### `src/index.css` 📐
Глобальные стили:
- Сброс margin/padding для всех элементов
- Базовые шрифты
- Конфигурация для body

#### `package.json` 📦
```json
{
  "dependencies": {
    "react": "^19.2.0",
    "react-dom": "^19.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^5.1.1",
    "vite": "npm:rolldown-vite@7.2.5"
  },
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  }
}
```

#### `vite.config.js` ⚙️
```javascript
export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    host: true,
  },
})
```

---

## 🔄 Процесс работы приложения

### 1. **Загрузка страницы**
```
User → Browser → React (App.jsx)
                 ↓
              Books Component    Authors Component
                 ↓                      ↓
            useEffect()           useEffect()
                 ↓                      ↓
            fetch()              fetch()
                 ↓                      ↓
         API GET /api/books   API GET /api/authors
                 ↓                      ↓
              SQLite                 SQLite
```

### 2. **Добавление книги**
```
User fills form → Клик "Добавить книгу"
                 ↓
          handleAddBook()
                 ↓
        Validate inputs
                 ↓
        fetch(POST /api/books)
                 ↓
          BooksController
                 ↓
          _context.Books.Add()
                 ↓
          _context.SaveChangesAsync()
                 ↓
          SQLite INSERT
                 ↓
          fetchBooks() (обновить список)
                 ↓
          Компонент перерендерится
```

### 3. **Удаление книги**
```
User clicks delete button
                 ↓
        handleDeleteBook(id)
                 ↓
    fetch(DELETE /api/books/id)
                 ↓
      BooksController.DeleteBook()
                 ↓
    _context.Books.Remove()
                 ↓
    _context.SaveChangesAsync()
                 ↓
    SQLite DELETE
                 ↓
    fetchBooks() (обновить список)
```

---

## 🗄️ Схема базы данных

### Books таблица
```
┌─────────────┬──────────────┬──────────────┐
│ Column Name │ Data Type    │ Constraints  │
├─────────────┼──────────────┼──────────────┤
│ Id          │ INTEGER      │ PRIMARY KEY  │
│ Title       │ VARCHAR(*)   │ NOT NULL     │
│ Year        │ INTEGER      │ NOT NULL     │
└─────────────┴──────────────┴──────────────┘
```

### Authors таблица
```
┌─────────────┬──────────────┬──────────────┐
│ Column Name │ Data Type    │ Constraints  │
├─────────────┼──────────────┼──────────────┤
│ Id          │ INTEGER      │ PRIMARY KEY  │
│ Name        │ VARCHAR(*)   │ NOT NULL     │
│ Country     │ VARCHAR(*)   │ NOT NULL     │
└─────────────┴──────────────┴──────────────┘
```

---

## 🔌 REST API Документация

### Books API

#### GET /api/books
**Описание:** Получить все книги  
**Метод:** GET  
**Параметры:** Нет  
**Успешный ответ (200):**
```json
[
  { "id": 1, "title": "1984", "year": 1949 },
  { "id": 2, "title": "The Great Gatsby", "year": 1925 }
]
```

#### GET /api/books/{id}
**Описание:** Получить одну книгу по ID  
**Метод:** GET  
**Параметры:** id (path)  
**Успешный ответ (200):**
```json
{ "id": 1, "title": "1984", "year": 1949 }
```
**Ошибка (404):** Book not found

#### POST /api/books
**Описание:** Создать новую книгу  
**Метод:** POST  
**Content-Type:** application/json  
**Body:**
```json
{ "title": "New Book", "year": 2024 }
```
**Успешный ответ (201):**
```json
{ "id": 3, "title": "New Book", "year": 2024 }
```

#### DELETE /api/books/{id}
**Описание:** Удалить книгу  
**Метод:** DELETE  
**Параметры:** id (path)  
**Успешный ответ:** 204 No Content  
**Ошибка (404):** Book not found

### Authors API

#### GET /api/authors
**Описание:** Получить всех авторов  
**Метод:** GET  
**Ответ (200):**
```json
[
  { "id": 1, "name": "George Orwell", "country": "UK" },
  { "id": 2, "name": "F. Scott Fitzgerald", "country": "USA" }
]
```

#### GET /api/authors/{id}
**Описание:** Получить одного автора по ID  
**Метод:** GET  
**Ответ (200):**
```json
{ "id": 1, "name": "George Orwell", "country": "UK" }
```

#### POST /api/authors
**Описание:** Создать нового автора  
**Метод:** POST  
**Body:**
```json
{ "name": "New Author", "country": "Country" }
```
**Ответ (201):**
```json
{ "id": 3, "name": "New Author", "country": "Country" }
```

#### DELETE /api/authors/{id}
**Описание:** Удалить автора  
**Метод:** DELETE  
**Успешный ответ:** 204 No Content

---

## 🚀 Инструкции по запуску

### Системные требования
- **Для Backend:** .NET 10 SDK
- **Для Frontend:** Node.js 18+ с npm

### Запуск Backend

```bash
cd backend

# Первый запуск
dotnet restore  # Загружает зависимости

# Запуск
dotnet run      # Запускает на https://localhost:5000
```

### Запуск Frontend

```bash
cd frontend

# Первый запуск
npm install     # Загружает зависимости

# Запуск
npm run dev     # Запускает на http://localhost:3000
```

### Production Build Frontend

```bash
npm run build   # Создает dist/ папку с оптимизированным кодом
npm run preview # Предпросмотр production версии
```

---

## 💾 База данных

### Автоматическое создание
При первом запуске Backend:
1. Program.cs вызывает `dbContext.Database.EnsureCreated()`
2. Entity Framework создает файл `app.db`
3. Создаются таблицы Books и Authors
4. БД готова к использованию

### Расположение
- **Путь:** `backend/app.db`
- **Тип:** SQLite3
- **Размер:** Минимальный (~8KB)

### Сброс БД
Если нужно очистить базу:
1. Остановите Backend (Ctrl+C)
2. Удалите файл `app.db`
3. Перезапустите Backend
4. БД будет пересоздана пустой

---

## 🎨 UI/UX Особенности

### Дизайн
- **Цветовая схема:** Фиолетовый градиент (современный стиль)
- **Макет:** Grid 2 колонки на desktop, 1 колонка на мобильных
- **Шрифт:** Segoe UI (системный шрифт, быстрая загрузка)
- **Анимации:** Плавные переходы 0.3s

### Интерактивность
- Форма с валидацией
- Кнопки с hover эффектами
- Списки с анимацией при наведении
- Отображение ошибок красным цветом

### Мобильная адаптация
```css
@media (max-width: 768px) {
  .main { grid-template-columns: 1fr; }
  /* Один столбец вместо двух */
}
```

---

## 🐛 Возможные ошибки и решения

| Ошибка | Причина | Решение |
|--------|---------|---------|
| Connection refused 5000 | Backend не запущен | Запустите `dotnet run` |
| CORS error | API недоступен | Проверьте AllowFrontend политику в Program.cs |
| 404 Not Found | Неправильный путь API | Проверьте URL в компонентах |
| Database locked | БД открыта в другом процессе | Закройте программы, удалите app.db |
| Cannot find module | npm пакеты не установлены | Выполните `npm install` |
| Port 3000/5000 в использовании | Другое приложение занимает порт | Закройте приложение или измените порт |

---

## 📚 Технологии и версии

| Технология | Версия | Назначение |
|-----------|--------|-----------|
| .NET | 10.0 | Runtime и фреймворк |
| C# | Latest | Язык программирования |
| ASP.NET Core | 10.0 | Web API |
| Entity Framework Core | 10.0.1 | ORM для БД |
| SQLite | Latest | База данных |
| React | 19.2.0 | UI фреймворк |
| Vite | 7.2.5 | Build tool |
| Node.js | 18+ | Runtime для frontend |

---

## ✅ Чеклист для проверки

- [x] Backend структура создана
- [x] Frontend структура создана
- [x] Models определены (Book, Author)
- [x] DbContext настроен
- [x] Controllers реализованы
- [x] React компоненты созданы
- [x] Стили добавлены
- [x] CORS настроен
- [x] БД автоматически создается
- [x] API endpoints протестированы
- [x] Frontend подключен к API
- [x] Документация написана

---

## 🎓 Обучающий материал

### Для Backend разработчиков
- Изучите `AppDbContext.cs` → как работает EF Core
- Посмотрите `BooksController.cs` → паттерн REST API
- Прочитайте `Program.cs` → конфигурация приложения

### Для Frontend разработчиков
- Изучите `Books.jsx` → useState и useEffect
- Посмотрите `fetch()` вызовы → асинхронные запросы
- Прочитайте `App.css` → CSS Grid и Flexbox

### Расширение функциональности
Вы можете добавить:
- Связь Many-to-Many между Books и Authors
- Поиск и фильтрацию
- Пагинацию
- Авторизацию и аутентификацию
- Unit тесты
- Docker контейнеры

---

## 📞 Поддержка

Проект полностью готов к использованию и развертыванию.  
Все файлы включены и документированы.

**Дата создания:** 30 декабря 2025  
**Статус:** Production Ready ✅

---

**Спасибо за использование "Системы учета книг"!** 📖
