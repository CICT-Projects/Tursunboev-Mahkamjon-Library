import { useState, useEffect } from 'react';

export default function Authors() {
  const [authors, setAuthors] = useState([]);
  const [name, setName] = useState('');
  const [country, setCountry] = useState('');
  const [error, setError] = useState('');

  const API_URL = 'http://localhost:5195/api/authors';

  useEffect(() => {
    fetchAuthors();
  }, []);

  const fetchAuthors = async () => {
    try {
      const response = await fetch(API_URL);
      if (response.ok) {
        const data = await response.json();
        setAuthors(data);
      }
    } catch (err) {
      setError('Ошибка при загрузке авторов');
    }
  };

  const handleAddAuthor = async (e) => {
    e.preventDefault();
    
    if (!name || !country) {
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
          name: name,
          country: country,
        }),
      });

      if (response.ok) {
        setName('');
        setCountry('');
        setError('');
        fetchAuthors();
      } else {
        setError('Ошибка при добавлении автора');
      }
    } catch (err) {
      setError('Ошибка при отправке запроса');
    }
  };

  const handleDeleteAuthor = async (id) => {
    try {
      const response = await fetch(`${API_URL}/${id}`, {
        method: 'DELETE',
      });

      if (response.ok) {
        fetchAuthors();
      } else {
        setError('Ошибка при удалении автора');
      }
    } catch (err) {
      setError('Ошибка при отправке запроса');
    }
  };

  return (
    <div className="section">
      <h2>✍️ Авторы</h2>
      
      <form onSubmit={handleAddAuthor} className="form">
        <input
          type="text"
          placeholder="Имя автора"
          value={name}
          onChange={(e) => setName(e.target.value)}
        />
        <input
          type="text"
          placeholder="Страна"
          value={country}
          onChange={(e) => setCountry(e.target.value)}
        />
        <button type="submit">Добавить автора</button>
      </form>

      {error && <div className="error">{error}</div>}

      <div className="list">
        {authors.length === 0 ? (
          <p className="empty">Нет авторов</p>
        ) : (
          authors.map((author) => (
            <div key={author.id} className="item">
              <div className="item-content">
                <strong>{author.name}</strong>
                <p className="item-meta">Страна: {author.country}</p>
              </div>
              <button
                onClick={() => handleDeleteAuthor(author.id)}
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
