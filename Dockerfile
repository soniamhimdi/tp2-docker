# ── Étape 1 : image de base légère et stable ──────────────────────────────────
FROM node:18-alpine

# ── Étape 2 : métadonnées ─────────────────────────────────────────────────────
LABEL maintainer="Sonia Mhimdi"
LABEL description="TP2 – Application Node.js dockerisée"

# ── Étape 3 : répertoire de travail dans le conteneur ─────────────────────────
WORKDIR /app

# ── Étape 4 : copier package.json EN PREMIER (optimisation du cache Docker) ───
# Si package.json ne change pas, Docker réutilise le cache de npm install
COPY ./package.json .

# ── Étape 5 : installer les dépendances (couche mise en cache séparément) ─────
RUN npm install 

# ── Étape 6 : copier le reste du code source ──────────────────────────────────
COPY . .

# ── Étape 7 : exposer le port d'écoute ───────────────────────────────────────
EXPOSE 3000

# ── Étape 8 : lancer l'application ────────────────────────────────────────────
CMD ["node", "app.js"]

