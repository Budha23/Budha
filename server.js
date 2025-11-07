const express = require('express');
const jwt = require('jsonwebtoken');
const bodyParser = require('body-parser');
const books = require('./books.js');

const app = express();
app.use(bodyParser.json());

const SECRET_KEY = "fingerprint_customer_12345";
const PORT = 5000;

let users = [];

const authenticateToken = (req, res, next) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  
  if (!token) {
    return res.status(401).json({message: "Access token required"});
  }
  
  jwt.verify(token, SECRET_KEY, (err, user) => {
    if (err) {
      return res.status(403).json({message: "Invalid or expired token"});
    }
    req.user = user;
    next();
  });
};

app.get('/', (req, res) => {
  res.json({
    message: "Welcome to Book Shop API",
    endpoints: {
      public: [
        "GET /books - Get all books",
        "GET /isbn/:isbn - Get book by ISBN",
        "GET /author/:author - Get books by author",
        "GET /title/:title - Get books by title",
        "GET /review/:isbn - Get book reviews by ISBN",
        "POST /register - Register new user",
        "POST /login - Login as registered user"
      ],
      authenticated: [
        "PUT /auth/review/:isbn - Add/modify review (requires token)",
        "DELETE /auth/review/:isbn - Delete your review (requires token)"
      ]
    }
  });
});

app.get('/books', (req, res) => {
  res.json(books);
});

app.get('/isbn/:isbn', (req, res) => {
  const isbn = req.params.isbn;
  const foundBooks = Object.values(books).filter(book => book.isbn === isbn);
  
  if (foundBooks.length > 0) {
    res.json(foundBooks[0]);
  } else {
    res.status(404).json({message: "Book not found"});
  }
});

app.get('/author/:author', (req, res) => {
  const author = req.params.author;
  const foundBooks = Object.values(books).filter(book => 
    book.author.toLowerCase().includes(author.toLowerCase())
  );
  
  if (foundBooks.length > 0) {
    res.json(foundBooks);
  } else {
    res.status(404).json({message: "No books found by this author"});
  }
});

app.get('/title/:title', (req, res) => {
  const title = req.params.title;
  const foundBooks = Object.values(books).filter(book => 
    book.title.toLowerCase().includes(title.toLowerCase())
  );
  
  if (foundBooks.length > 0) {
    res.json(foundBooks);
  } else {
    res.status(404).json({message: "No books found with this title"});
  }
});

app.get('/review/:isbn', (req, res) => {
  const isbn = req.params.isbn;
  const book = Object.values(books).find(book => book.isbn === isbn);
  
  if (book) {
    res.json(book.reviews);
  } else {
    res.status(404).json({message: "Book not found"});
  }
});

app.post('/register', (req, res) => {
  const { username, password } = req.body;
  
  if (!username || !password) {
    return res.status(400).json({message: "Username and password required"});
  }
  
  const userExists = users.find(user => user.username === username);
  if (userExists) {
    return res.status(409).json({message: "User already exists"});
  }
  
  users.push({ username, password });
  res.status(201).json({message: "User registered successfully"});
});

app.post('/login', (req, res) => {
  const { username, password } = req.body;
  
  if (!username || !password) {
    return res.status(400).json({message: "Username and password required"});
  }
  
  const user = users.find(u => u.username === username && u.password === password);
  
  if (!user) {
    return res.status(401).json({message: "Invalid username or password"});
  }
  
  const token = jwt.sign({ username: user.username }, SECRET_KEY, { expiresIn: '1h' });
  res.json({
    message: "Login successful",
    token: token
  });
});

app.put('/auth/review/:isbn', authenticateToken, (req, res) => {
  const isbn = req.params.isbn;
  const { review } = req.body;
  const username = req.user.username;
  
  if (!review) {
    return res.status(400).json({message: "Review text required"});
  }
  
  const book = Object.values(books).find(book => book.isbn === isbn);
  
  if (!book) {
    return res.status(404).json({message: "Book not found"});
  }
  
  book.reviews[username] = review;
  res.json({
    message: "Review added/updated successfully",
    reviews: book.reviews
  });
});

app.delete('/auth/review/:isbn', authenticateToken, (req, res) => {
  const isbn = req.params.isbn;
  const username = req.user.username;
  
  const book = Object.values(books).find(book => book.isbn === isbn);
  
  if (!book) {
    return res.status(404).json({message: "Book not found"});
  }
  
  if (!book.reviews[username]) {
    return res.status(404).json({message: "No review found from this user"});
  }
  
  delete book.reviews[username];
  res.json({
    message: "Review deleted successfully",
    reviews: book.reviews
  });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Book Shop API server is running on port ${PORT}`);
});
