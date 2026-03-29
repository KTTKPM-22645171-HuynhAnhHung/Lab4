const express = require("express");
const app = express();
const port = 3000;

app.get("/", (req, res) => {
  res.send("Hello từ Node.js Multi-stage Build siêu nhẹ!");
});

app.listen(port, () => {
  console.log(`App running at http://localhost:${port}`);
});
