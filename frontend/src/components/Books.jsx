import { useState, useEffect } from 'react';

export default function Books() {
  const [books, setBooks] = useState([]);
  const [title, setTitle] = useState('');
  const [year, setYear] = useState('');
  const [error, setError] = useState('');

  const API_URL = 'http://localhost:5195/api/books';

  useEffect(() => {
    fetchBooks();
  }, []);

  const fetchBooks = async () => {
    try {
      const response = await fetch(API_URL);
      if (response.ok) {
        const data = await response.json();
        setBooks(data);
      }
    } catch (err) {
      setError('Ошибка при загрузке книг');
    }
  };

  const handleAddBook = async (e) => {
    e.preventDefault();
    
    if (!title || !year) {
      setError('Заполните все поля');
      return;
    }

    try {
      const response = await fetch(API_URL, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          title: title,
          year: parseInt(year),
        }),
      });

      if (response.ok) {
        setTitle('');
        setYear('');
        setError('');
        fetchBooks();
      } else {
        setError('Ошибка при добавлении книги');
      }
    } catch (err) {
      setError('Ошибка при отправке запроса');
    }
  };

  const handleDeleteBook = async (id) => {
    try {
      const response = await fetch(`${API_URL}/${id}`, {
        method: 'DELETE',
      });

      if (response.ok) {
        fetchBooks();
      } else {
        setError('Ошибка при удалении книги');
      }
    } catch (err) {
      setError('Ошибка при отправке запроса');
    }
  };

  return (
    <div className="section">
      <h2>📚 Книги</h2>
      
      <form onSubmit={handleAddBook} className="form">
        <input
          type="text"
          placeholder="Название книги"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
        />
        <input
          type="number"
          placeholder="Год издания"
          value={year}
          onChange={(e) => setYear(e.target.value)}
        />
        <button type="submit">Добавить книгу</button>
      </form>

      {error && <div className="error">{error}</div>}

      <div className="list">
        {books.length === 0 ? (
          <p className="empty">Нет книг</p>
        ) : (
          books.map((book) => (
            <div key={book.id} className="item">
              <div className="item-content">
                <strong>{book.title}</strong>
                <p className="item-meta">Год: {book.year}</p>
              </div>
              <button
                onClick={() => handleDeleteBook(book.id)}
                className="delete-btn"
              >
                Удалить
              </button>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
