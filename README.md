# TP2 – Application Node.js Dockerisée

Application HTTP simple développée avec Node.js et containerisée avec Docker.

---

## Structure du projet

```
tp2-docker/
├── app.js          # Code source de l'application
├── package.json    # Métadonnées Node.js
├── Dockerfile      # Instructions de construction de l'image
├── .dockerignore   # Fichiers exclus de l'image
├── .gitignore      # Fichiers exclus du dépôt
└── README.md       # Documentation
```

---

## Construire l'image

```bash
docker build -t soniamhimdi/tp2-nodejs:v1.0 .
```

---

## Lancer le conteneur

```bash
docker run -p 3000:3000 soniamhimdi/tp2-nodejs:v1.0
```

L'application est accessible à : **http://localhost:3000**

---

## Port utilisé

| Port conteneur | Port hôte |
|----------------|-----------|
| 3000           | 3000      |

---

## Récupérer l'image depuis Docker Hub

```bash
docker pull soniamhimdi/tp2-nodejs:v1.0
docker run -p 3000:3000 soniamhimdi/tp2-nodejs:v1.0
```

---

## Liens de remise

-  **GitHub** : https://github.com/soniamhimdi/tp2-docker
-  **Docker Hub** : https://hub.docker.com/r/soniamhimdi/tp2-nodejs

---

**Sonia Mhimdi** – AEC Développement de logiciels, Collège de Maisonneuve · 2026