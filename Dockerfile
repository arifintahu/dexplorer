# Stage 1: build the static app
FROM node:22-alpine AS builder

WORKDIR /app

RUN corepack enable && corepack prepare pnpm@9 --activate

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile --ignore-scripts

COPY . .

# Build without bypass mode baked in; the container sets it at start.
RUN RPC_ADDRESS= CHAIN_NAME= pnpm build

# Stage 2: serve with nginx
FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf

RUN rm -rf /usr/share/nginx/html/*
COPY --from=builder /app/dist /usr/share/nginx/html

# Writes /usr/share/nginx/html/config.js from DEXPLORER_* env at start.
COPY docker/40-dexplorer-config.sh /docker-entrypoint.d/40-dexplorer-config.sh
RUN chmod +x /docker-entrypoint.d/40-dexplorer-config.sh

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
