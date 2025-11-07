#!/bin/bash

echo "==========================================="
echo "BOOK SHOP API - ALL TASKS DEMONSTRATION"
echo "==========================================="
echo ""

echo "TASK 1: Get all books"
echo "-------------------------------------------"
curl -s http://localhost:5000/books | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 2: Get book by ISBN"
echo "-------------------------------------------"
curl -s http://localhost:5000/isbn/978-0-14-143951-8 | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 3: Get books by author"
echo "-------------------------------------------"
curl -s "http://localhost:5000/author/Jane%20Austen" | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 4: Get books by title"
echo "-------------------------------------------"
curl -s http://localhost:5000/title/Pride | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 5: Get book review"
echo "-------------------------------------------"
curl -s http://localhost:5000/review/978-0-14-143951-8 | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 6: Register new user"
echo "-------------------------------------------"
curl -s -X POST http://localhost:5000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}' | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 7: Login as registered user"
echo "-------------------------------------------"
RESPONSE=$(curl -s -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"student123","password":"mypassword"}')
echo "$RESPONSE" | jq '.'
TOKEN=$(echo "$RESPONSE" | jq -r '.token')
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 8: Add/modify book review"
echo "-------------------------------------------"
curl -s -X PUT http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"review":"Excellent book! A timeless classic that everyone should read."}' | jq '.'
echo ""
read -p "Press Enter for next task..."
echo ""

echo "TASK 9: Delete book review"
echo "-------------------------------------------"
curl -s -X DELETE http://localhost:5000/auth/review/978-0-14-143951-8 \
  -H "Authorization: Bearer $TOKEN" | jq '.'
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
