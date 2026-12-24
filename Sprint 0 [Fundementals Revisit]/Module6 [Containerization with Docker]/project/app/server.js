const express = require("express");
const path = require("path");

const app = express();
const PORT = process.env.PORT || 3000;

// Serve the dashboard UI from the public folder.
app.use(express.static(path.join(__dirname, "public")));

// Simple health endpoint - handy for checking the container is up.
app.get("/health", (req, res) => {
  res.json({ status: "ok", service: "nimbus-diagnostics" });
});

app.listen(PORT, () => {
  console.log(`Nimbus Diagnostics Dashboard listening on port ${PORT}`);
});
