const express = require("express");
const router = express.Router();
const { addBook, getBooks, deleteBook } = require("../controllers/managementController");
const { authenticate, authorizeAdmin } = require("../middleware/authenticator");

// Add book (admin only)
router.post("/", authenticate, authorizeAdmin, addBook);

// Get all books (any logged-in user)
router.get("/", authenticate, getBooks);

// Delete book (admin only)
router.delete("/:id", authenticate, authorizeAdmin, deleteBook);

module.exports = router;
