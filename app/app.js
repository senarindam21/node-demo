import express from "express";
process.loadEnvFile();

const port = process.env.PORT || 3000;
const app = express();
app.use(express.json());

app.get('/', function (req, res) {
  res.send('Hello World!');
});

app.listen(port, function () {
  console.log(`Example app listening on port ${port}!`);
});
