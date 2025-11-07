
const axios = require("axios");

const BASE_URL = "http://localhost:5000";

async function getAllBooksAsync() {
  try {
    const response = await axios.get(`${BASE_URL}/books`);
    console.log("\n========== Task 10: Get All Books (Async/Await) ==========");
    console.log(JSON.stringify(response.data, null, 2));
    return response.data;
  } catch (error) {
    console.error("Error fetching books:", error.message);
  }
}

function searchByISBN(isbn) {
  return new Promise((resolve, reject) => {
    axios
      .get(`${BASE_URL}/isbn/${isbn}`)
      .then((response) => {
        console.log(
          "\n========== Task 11: Search by ISBN (Promises) ==========",
        );
        console.log(JSON.stringify(response.data, null, 2));
        resolve(response.data);
      })
      .catch((error) => {
        console.error("Error searching by ISBN:", error.message);
        reject(error);
      });
  });
}

async function searchByAuthor(author) {
  try {
    const response = await axios.get(`${BASE_URL}/author/${author}`);
    console.log("\n========== Task 12: Search by Author ==========");
    console.log(JSON.stringify(response.data, null, 2));
    return response.data;
  } catch (error) {
    console.error("Error searching by author:", error.message);
  }
}

async function searchByTitle(title) {
  try {
    const response = await axios.get(`${BASE_URL}/title/${title}`);
    console.log("\n========== Task 13: Search by Title ==========");
    console.log(JSON.stringify(response.data, null, 2));
    return response.data;
  } catch (error) {
    console.error("Error searching by title:", error.message);
  }
}

async function runAllTests() {
  console.log("=".repeat(60));
  console.log("Starting Book Shop API Client Tests");
  console.log("=".repeat(60));

  await getAllBooksAsync();

  await searchByISBN("978-0-14-143951-8");

  await searchByAuthor("Jane Austen");

  await searchByTitle("Pride");

  console.log("\n" + "=".repeat(60));
  console.log("All tests completed!");
  console.log("=".repeat(60));
}

if (require.main === module) {
  runAllTests();
}

module.exports = {
  getAllBooksAsync,
  searchByISBN,
  searchByAuthor,
  searchByTitle,
};
