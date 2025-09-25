const mongoose = require("mongoose");

const userSchema = new mongoose.Schema({
  name: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  password: { type: String, required: true },
  role: { type: String, enum: ["user", "admin"], default: "user" },
  status: { type: String, enum: ["Active", "Blocked"], default: "Active" },
  createdAt: { type: Date, default: Date.now }
});

// Check if model already exists to prevent OverwriteModelError
module.exports = mongoose.models.User || mongoose.model("user", userSchema);
