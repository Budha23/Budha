#!/bin/bash

echo "=========================================="
echo "Testing Book Shop API"
echo "=========================================="

echo -e "\n1. Testing GET /books (Get all books)"
curl -s http://localhost:5000/books | head -20

echo -e "\n\n2. Testing GET /isbn/:isbn (Get book by ISBN)"
curl -s http://localhost:5000/isbn/978-0-14-143951-8

echo -e "\n\n3. Testing GET /author/:author (Get books by author)"
curl -s http://localhost:5000/author/Jane%20Austen

echo -e "\n\n4. Testing GET /title/:title (Get books by title)"
curl -s http://localhost:5000/title/Pride

echo -e "\n\n5. Testing GET /review/:isbn (Get reviews)"
curl -s http://localhost:5000/review/978-0-14-143951-8

echo -e "\n\n6. Testing POST /register (Register user)"
curl -s -X POST http://localhost:5000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"test123"}'

echo -e "\n\n7. Testing POST /login (Login)"
TOKEN=$(curl -s -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"test123"}' | grep -o '"token":"[^"]*' | cut -d'"' -f4)

echo "Token received: ${TOKEN:0:20}..."

echo -e "\n\n8. Testing PUT /auth/review/:isbn (Add review - authenticated)"
curl -s -X PUT http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"review":"Excellent book! A must-read classic."}'

echo -e "\n\n9. Verify review was added"
curl -s http://localhost:5000/review/978-0-14-143951-8

echo -e "\n\n10. Testing DELETE /auth/review/:isbn (Delete review - authenticated)"
curl -s -X DELETE http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Authorization: Bearer $TOKEN"

echo -e "\n\n=========================================="
echo "All API tests completed!"
echo "=========================================="
