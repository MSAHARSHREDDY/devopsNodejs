import express from 'express';
const app = express();

const PORT =  8080;
app.get('/', (req, res) => {
  res.send('Devprojects API is running');
});


app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});

export default app;