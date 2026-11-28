# Backend-only Dockerfile for Railway (Root Directory = "backend").
# PDF generation uses @sparticuz/chromium (self-contained) — no system Chrome needed.
# This cuts build time from ~25 min to ~3 min.

FROM node:22-bookworm-slim

# Runtime libs required by @sparticuz/chromium's bundled Chromium
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libatspi2.0-0 \
    libcairo2 \
    libcups2 \
    libdbus-1-3 \
    libdrm2 \
    libgbm1 \
    libglib2.0-0 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libpango-1.0-0 \
    libx11-6 \
    libx11-xcb1 \
    libxcb1 \
    libxcomposite1 \
    libxdamage1 \
    libxext6 \
    libxfixes3 \
    libxkbcommon0 \
    libxrandr2 \
    xdg-utils \
    && rm -rf /var/lib/apt/lists/*

# Do NOT download Chromium via puppeteer-core install;
# @sparticuz/chromium supplies the binary at runtime.
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV NODE_ENV=production

WORKDIR /app

# Build context is backend/ (Railway Root Directory = "backend")
COPY package.json package-lock.json* ./
RUN npm install --include=dev
COPY . .
RUN npx prisma generate && npm run build

EXPOSE 5000
CMD ["sh", "-c", "npx prisma db push --accept-data-loss || true; node dist/index.js"]
