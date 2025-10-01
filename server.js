import express from "express";
import dotenv from "dotenv";

dotenv.config();

const app = express();

const PORT = process.env.PORTSSS || 3000;

app.get("/", (req, res) => {
  res.status(200).json({ message: "The default route is working fine! ✅🐳" });
});

app.listen(PORT, () => {
  console.log(`App is running on PORT: ${PORT}`);
});
