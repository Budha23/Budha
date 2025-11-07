# Book Shop API - Final Project

A complete book shop REST API with user authentication and a Node.js client demonstrating async/await and Promises.

## Project Overview

This project implements all 13 required tasks:

### General Users (Public Endpoints)
- **Task 1**: Get all books available in the shop
- **Task 2**: Get books based on ISBN
- **Task 3**: Get all books by Author
- **Task 4**: Get all books based on Title
- **Task 5**: Get book reviews
- **Task 6**: Register new user
- **Task 7**: Login as registered user

### Registered Users (Authenticated Endpoints)
- **Task 8**: Add/Modify a book review
- **Task 9**: Delete book review

### Node.js Client with Async/Await and Promises
- **Task 10**: Get all books using async/await
- **Task 11**: Search by ISBN using Promises
- **Task 12**: Search by Author using async/await
- **Task 13**: Search by Title using async/await

## Installation

```bash
npm install
```

## Running the Application

### Start the Server
```bash
npm start
```

The server will run on `http://localhost:5000`

### Run the Client (in a separate terminal)
```bash
npm run client
```

## API Endpoints

### Public Endpoints (No Authentication Required)

#### 1. Get All Books
```
GET /books
```

#### 2. Get Book by ISBN
```
GET /isbn/:isbn
```
Example: `GET /isbn/978-0-14-143951-8`

#### 3. Get Books by Author
```
GET /author/:author
```
Example: `GET /author/Jane Austen`

#### 4. Get Books by Title
```
GET /title/:title
```
Example: `GET /title/Pride`

#### 5. Get Book Reviews by ISBN
```
GET /review/:isbn
```
Example: `GET /review/978-0-14-143951-8`

#### 6. Register New User
```
POST /register
Content-Type: application/json

{
  "username": "testuser",
  "password": "testpass"
}
```

#### 7. Login
```
POST /login
Content-Type: application/json

{
  "username": "testuser",
  "password": "testpass"
}
```

Returns a JWT token for authentication.

### Authenticated Endpoints (Require JWT Token)

#### 8. Add/Modify Review
```
PUT /auth/review/:isbn
Authorization: Bearer <token>
Content-Type: application/json

{
  "review": "This is an excellent book!"
}
```

#### 9. Delete Review
```
DELETE /auth/review/:isbn
Authorization: Bearer <token>
```

## Testing with cURL

### Register a User
```bash
curl -X POST http://localhost:5000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"password123"}'
```

### Login
```bash
curl -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"password123"}'
```

### Get All Books
```bash
curl http://localhost:5000/books
```

### Add a Review (requires token from login)
```bash
curl -X PUT http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{"review":"Amazing book, highly recommend!"}'
```

### Delete a Review (requires token from login)
```bash
curl -X DELETE http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## Client Implementation

The `client.js` file demonstrates the four required methods:

1. **getAllBooksAsync()** - Uses async/await (Task 10)
2. **searchByISBN()** - Uses Promises (Task 11)
3. **searchByAuthor()** - Uses async/await (Task 12)
4. **searchByTitle()** - Uses async/await (Task 13)

## Project Structure

```
book-shop-api/
├── server.js          # Express server with all API endpoints
├── client.js          # Node.js client with async/await and Promises
├── books.js           # Book data collection
├── package.json       # Project dependencies
└── README.md          # This file
```

## Technologies Used

- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **JWT (jsonwebtoken)** - Authentication
- **Axios** - HTTP client for Node.js client
- **body-parser** - Parse incoming request bodies

## Features

- RESTful API design
- JWT-based authentication
- In-memory data storage
- User registration and login
- Book search by ISBN, author, and title
- Review system (add, modify, delete)
- Separate client demonstrating async/await and Promises

## Notes

### Educational Implementation
This project is designed for learning purposes and demonstrates all required functionality. The following simplifications have been made for educational clarity:

- **In-memory data storage**: Data resets when the server restarts
- **Plain-text passwords**: Simplified for demonstration purposes
- **Hard-coded JWT secret**: Embedded in code for simplicity

### Production Considerations
For a production deployment, you would need to:
- Integrate with a database (MongoDB, PostgreSQL, etc.) for persistent storage
- Hash passwords using bcrypt or similar library
- Store the JWT SECRET_KEY in environment variables
- Implement HTTPS for secure communication
- Add rate limiting and input validation
- Set up proper error logging and monitoring
