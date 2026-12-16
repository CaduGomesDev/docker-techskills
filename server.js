const http = require('node:http');

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json; charset=utf-8' });
  res.end(JSON.stringify({ mensagem: 'Olá do meu app no Docker!', rota: req.url }));
});

server.listen(PORT, () => {
  console.log(`App ouvindo na porta ${PORT}`);
});
