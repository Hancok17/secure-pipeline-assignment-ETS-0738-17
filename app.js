const express = require("express");
const app = express();

const ALLOWED_ACTIONS = {
  ping: "pong",
  status: "ok",
};

app.get("/run", (req, res) => {
  const action = String(req.query.action || "");
  if (!Object.prototype.hasOwnProperty.call(ALLOWED_ACTIONS, action)) {
    return res.status(400).json({ error: "Unsupported action" });
  }

  return res.json({ status: ALLOWED_ACTIONS[action] });
});

module.exports = app;
