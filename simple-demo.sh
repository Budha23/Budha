#!/bin/bash

echo "==========================================="
echo "BOOK SHOP API - ALL TASKS DEMONSTRATION"
echo "==========================================="
echo ""

echo "TASK 1: Get all books"
echo "-------------------------------------------"
curl -s http://localhost:5000/books
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 2: Get book by ISBN"
echo "-------------------------------------------"
curl -s http://localhost:5000/isbn/978-0-14-143951-8
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 3: Get books by author"
echo "-------------------------------------------"
curl -s "http://localhost:5000/author/Jane%20Austen"
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 4: Get books by title"
echo "-------------------------------------------"
curl -s http://localhost:5000/title/Pride
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 5: Get book review"
echo "-------------------------------------------"
curl -s http://localhost:5000/review/978-0-14-143951-8
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 6: Register new user"
echo "-------------------------------------------"
curl -s -X POST http://localhost:5000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}'
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 7: Login as registered user"
echo "-------------------------------------------"
RESPONSE=$(curl -s -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}')
echo "$RESPONSE"
TOKEN=$(echo "$RESPONSE" | grep -o '"token":"[^"]*' | cut -d'"' -f4)
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 8: Add/modify book review"
echo "-------------------------------------------"
curl -s -X PUT http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"review":"Excellent book! A timeless classic that everyone should read."}'
echo ""
echo ""
read -p "Press Enter for next task..."

echo ""
echo "TASK 9: Delete book review"
echo "-------------------------------------------"
curl -s -X DELETE http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Authorization: Bearer $TOKEN"
echo ""
echo ""
read -p "Press Enter to see Tasks 10-13..."

echo ""
echo "==========================================="
echo "TASKS 10-13: Running Node.js Client"
echo "==========================================="
echo ""
node client.js

echo ""
echo "==========================================="
echo "ALL TASKS COMPLETED!"
echo "==========================================="
