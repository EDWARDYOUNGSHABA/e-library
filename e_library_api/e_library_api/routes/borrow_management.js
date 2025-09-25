const express = require("express");
const router = express.Router();
const { createRequest, getRequests, updateStatus } = require("../controllers/borrow_managementController");
const { authenticate, authorizeAdmin } = require("../middleware/authenticator");

// Borrow a book (any logged-in user)
router.post("/", authenticate, createRequest);

// Admin: view all borrow requests
router.get("/", authenticate, authorizeAdmin, getRequests);

// Admin: update borrow request status
router.patch("/:id", authenticate, authorizeAdmin, updateStatus);

module.exports = router;
