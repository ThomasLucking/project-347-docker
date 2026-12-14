# Une seule étape (sans multi-stage). Les build args choisissent la version dev ou prod.
FROM node:22-alpine
WORKDIR /app
RUN corepack enable && corepack prepare pnpm@10 --activate

# Dépendances d'abord : couche en cache tant que package.json / lockfile ne changent pas
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .

# Valeurs par défaut = prod
# RSBUILD_COMMAND : "preview" (fichiers compilés) ou "dev" (hot reload)
ARG RSBUILD_COMMAND=preview
ARG PUBLIC_DEBUG=false
# Adresse de l'API vue par le navigateur
ARG PUBLIC_API_URL=http://localhost:8081/todos
ENV RSBUILD_COMMAND=$RSBUILD_COMMAND PUBLIC_DEBUG=$PUBLIC_DEBUG PUBLIC_API_URL=$PUBLIC_API_URL

RUN pnpm build

EXPOSE 3000
CMD ["sh", "-c", "exec pnpm exec rsbuild $RSBUILD_COMMAND --host 0.0.0.0 --port 3000"]
