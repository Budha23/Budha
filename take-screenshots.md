# Screenshot Guide for Book Shop API Assignment

## How to Take Screenshots for Each Task

### Tasks 1-9: API Endpoints (Use Browser or cURL)

**Open your browser to these URLs OR use the curl commands in Console:**

#### Task 1: Get all books (1-getallbooks.png)
- **URL:** `http://localhost:5000/books`
- **Command:** `curl http://localhost:5000/books`
- Take a screenshot showing all 10 books

#### Task 2: Get book by ISBN (2-getdetailsISBN.png)
- **URL:** `http://localhost:5000/isbn/978-0-14-143951-8`
- **Command:** `curl http://localhost:5000/isbn/978-0-14-143951-8`
- Take a screenshot showing Jane Austen's "Pride and Prejudice"

#### Task 3: Get books by author (3-getbooksbyauthor.png)
- **URL:** `http://localhost:5000/author/Jane Austen`
- **Command:** `curl "http://localhost:5000/author/Jane%20Austen"`
- Take a screenshot showing books by Jane Austen

#### Task 4: Get books by title (4-getbooksbytitle.png)
- **URL:** `http://localhost:5000/title/Pride`
- **Command:** `curl http://localhost:5000/title/Pride`
- Take a screenshot showing books with "Pride" in title

#### Task 5: Get book review (5-getbookreview.png)
- **URL:** `http://localhost:5000/review/978-0-14-143951-8`
- **Command:** `curl http://localhost:5000/review/978-0-14-143951-8`
- Take a screenshot showing reviews (may be empty initially)

#### Task 6: Register new user (6-register.png)
**Command:**
```bash
curl -X POST http://localhost:5000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}'
```
- Take a screenshot showing "User registered successfully"

#### Task 7: Login (7-login.png)
**Command:**
```bash
curl -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}'
```
- Take a screenshot showing the JWT token received

#### Task 8: Add review (8-reviewadded.png)
**First, save your token from Task 7, then:**
```bash
curl -X PUT http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{"review":"Excellent book! Highly recommended."}'
```
- Take a screenshot showing "Review added/updated successfully"

#### Task 9: Delete review (9-deletereview.png)
```bash
curl -X DELETE http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```
- Take a screenshot showing "Review deleted successfully"

---

### Tasks 10-13: Node.js Client (Run the client)

**Command:** `npm run client`

This will show all 4 tasks at once:
- **Task 10:** First output - "Get All Books (Async/Await)"
- **Task 11:** Second output - "Search by ISBN (Promises)"
- **Task 12:** Third output - "Search by Author"
- **Task 13:** Fourth output - "Search by Title"

Take 4 separate screenshots, one for each task section.

---

### Task 14: GitHub Link
You'll need to:
1. Create a GitHub account if you don't have one
2. Create a new repository
3. Upload your code files
4. Submit the GitHub repository URL
