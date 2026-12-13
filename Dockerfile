# ── OutreachFlow — production image ──
FROM node:22-slim

# Prisma engines need openssl on debian-slim
RUN apt-get update -y \
 && apt-get install -y --no-install-recommends openssl \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# install deps first (better layer caching) — schema needed for postinstall generate
COPY package.json package-lock.json ./
COPY prisma ./prisma
RUN npm install --no-audit --no-fund

# app source
COPY . .

# NEXT_PUBLIC_* values are inlined at build time
ARG NEXT_PUBLIC_APP_URL="http://localhost:8080"
ENV NEXT_PUBLIC_APP_URL=$NEXT_PUBLIC_APP_URL

RUN npx prisma generate \
 && npm run build

# entrypoint (printf → guaranteed LF endings, no CRLF pitfalls)
RUN printf '#!/bin/sh\nset -e\nmkdir -p /app/data\necho "[outreachflow] applying database schema..."\nnpx prisma db push --skip-generate\necho "[outreachflow] starting server on :3000"\nexec npm run start -- -p 3000\n' > /usr/local/bin/entry.sh \
 && chmod +x /usr/local/bin/entry.sh

ENV NODE_ENV=production \
    DATABASE_URL="file:/app/data/dev.db" \
    APP_URL="http://localhost:8080"

EXPOSE 3000

ENTRYPOINT ["/usr/local/bin/entry.sh"]
