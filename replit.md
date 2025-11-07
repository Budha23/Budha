# Book Shop API Project

## Overview
A complete Node.js/Express REST API for a book shop with user authentication and a client demonstrating async/await and Promises. This project fulfills all 13 tasks required for the final assignment.

## Recent Changes
- **2025-01-07**: Initial project setup
  - Created Express server with all API endpoints
  - Implemented JWT authentication for user login and registration
  - Built public endpoints for book search and reviews
  - Created authenticated endpoints for adding/deleting reviews
  - Developed Node.js client with async/await and Promises
  - Added comprehensive documentation

## Project Architecture

### Backend Server (server.js)
- Express.js web server running on port 5000
- JWT-based authentication middleware
- In-memory data storage for books and users
- RESTful API endpoints for:
  - Public access: book listing, search, and review viewing
  - User management: registration and login
  - Authenticated access: review management

### Client (client.js)
- Node.js client using Axios
- Demonstrates async/await pattern (Tasks 10, 12, 13)
- Demonstrates Promises pattern (Task 11)
- Four main methods for API interaction

### Data (books.js)
- Pre-populated book collection with 10 classic books
- Each book includes: author, title, ISBN, and reviews object

## Key Features
1. **Public Endpoints**: Anyone can browse books and read reviews
2. **User Authentication**: JWT tokens for secure user sessions
3. **Review System**: Authenticated users can add, modify, and delete reviews
4. **Async Patterns**: Client demonstrates both async/await and Promises

## Assignment Tasks Completed
✓ Task 1-5: Public endpoints (get books, by ISBN, by author, by title, reviews)
✓ Task 6-7: User registration and login
✓ Task 8-9: Authenticated review operations
✓ Task 10-13: Node.js client with async/await and Promises

## Technologies
- Node.js (v20)
- Express.js
- JWT (jsonwebtoken)
- Axios
- body-parser
