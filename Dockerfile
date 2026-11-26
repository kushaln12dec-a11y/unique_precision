# Backend-only build for Railway.
# The frontend is deployed separately on Cloudflare Pages.
# PDF generation uses @sparticuz/chromium (self-contained) — no system Chrome needed.

FROM node:22-bookworm-slim

# Only the minimal libs @sparticuz/chromium needs at runtime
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

# Tell puppeteer-core NOT to download its own Chromium bundle;
# @sparticuz/chromium supplies the binary at runtime instead.
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV NODE_ENV=production

WORKDIR /app/backend

COPY backend/package.json backend/package-lock.json* ./
RUN npm install --include=dev

COPY backend ./
RUN npx prisma generate && npm run build

EXPOSE 5000
CMD ["sh", "-c", "npx prisma db push --accept-data-loss || true; node dist/index.js"]
