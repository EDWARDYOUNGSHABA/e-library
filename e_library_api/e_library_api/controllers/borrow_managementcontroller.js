const BorrowRequest = require("../models/borrow_management");

// Create new borrow request (any logged-in user)
exports.createRequest = async (req, res) => {
  try {
    const { book, borrowDate, returnDate } = req.body;
    const user = req.user.id; // from JWT token

    if (!book || !borrowDate || !returnDate)
      return res.status(400).json({ message: "All fields are required." });

    const request = new BorrowRequest({ user, book, borrowDate, returnDate, status: "Pending" });
    await request.save();
    res.status(201).json({ message: "Borrow request created", request });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};

// Get all borrow requests (admin only)
exports.getRequests = async (req, res) => {
  try {
    const requests = await BorrowRequest.find().populate("user book").sort({ createdAt: -1 });
    res.json(requests);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};

// Update borrow request status (admin only)
exports.updateStatus = async (req, res) => {
  try {
    const { id } = req.params;
    const { status } = req.body;

    if (!["Pending", "Approved", "Rejected"].includes(status))
      return res.status(400).json({ message: "Invalid status value." });

    const request = await BorrowRequest.findByIdAndUpdate(
      id,
      { status },
      { new: true }
    );

    if (!request) return res.status(404).json({ message: "Request not found." });

    res.json({ message: `Request ${status}`, request });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};
