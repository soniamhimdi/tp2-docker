const http = require('http');

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
  res.end(`
    <!DOCTYPE html>
    <html lang="fr">
    <head>
      <meta charset="UTF-8">
      <title>TP2 – Node.js Docker</title>
    </head>
    <body>
      <h1>Application Node.js Dockerisée</h1>
      <p>Le serveur fonctionne sur le port <strong>${PORT}</strong>.</p>
      <p>TP2 – Collège de Maisonneuve · 2026</p>
    </body>
    </html>
  `);
});

server.listen(PORT, () => {
  console.log(`Serveur démarré sur http://localhost:${PORT}`);
});