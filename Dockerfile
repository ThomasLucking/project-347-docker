# Une seule image pour dev et prod (sans multi-stage).
# Par défaut : build de prod servi en statique. Le dev remplace la commande (voir docker-compose.yaml).
FROM node:22-alpine
WORKDIR /app
RUN corepack enable && corepack prepare pnpm@10 --activate

# Dépendances d'abord : couche en cache tant que package.json / lockfile ne changent pas
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

EXPOSE 3000
CMD ["pnpm", "exec", "rsbuild", "preview", "--host", "0.0.0.0", "--port", "3000"]
