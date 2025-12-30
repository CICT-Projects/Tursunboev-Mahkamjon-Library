import './App.css'
import Books from './components/Books'
import Authors from './components/Authors'

function App() {
  return (
    <div className="container">
      <header className="header">
        <h1>📖 Система учета книг</h1>
        <p className="subtitle">Управление книгами и авторами</p>
      </header>
      
      <main className="main">
        <Books />
        <Authors />
      </main>
      
      <footer className="footer">
        <p>© 2025 Система учета книг</p>
      </footer>
    </div>
  )
}

export default App
