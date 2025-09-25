// index.js
const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");
require("dotenv").config();

const app = express();

// -------------------- Middleware --------------------
app.use(cors());
app.use(express.json()); // built-in body parser

// -------------------- MongoDB Connection --------------------
mongoose
  .connect(process.env.MONGO_URI, {
    useNewUrlParser: true,
    useUnifiedTopology: true,
  })
  .then(() => console.log("✅ MongoDB Connected..."))
  .catch((err) => console.error("❌ MongoDB Connection Error:", err));

// -------------------- Routes --------------------
// Wrap require in try/catch to detect errors early
let authRoutes, bookRoutes, borrowRoutes, userRoutes;

try {
  authRoutes = require("./routes/authentication");
  bookRoutes = require("./routes/management");
  borrowRoutes = require("./routes/borrow_management");
  userRoutes = require("./routes/user");
} catch (err) {
  console.error("❌ Error loading routes:", err);
  process.exit(1);
}

// -------------------- API endpoints --------------------
if (authRoutes) app.use("/api/authentication", authRoutes);       // Admin/User registration & login
if (bookRoutes) app.use("/api/management", bookRoutes);           // Book management: add, get, delete
if (borrowRoutes) app.use("/api/borrow_management", borrowRoutes); // Borrow/Return requests
if (userRoutes) app.use("/api/user", userRoutes);                 // User management: list, block/unblock

// -------------------- Test Route --------------------
app.get("/", (req, res) => {
  res.send("📚 E-Library API is running...");
});

// -------------------- Start Server --------------------
const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
});
