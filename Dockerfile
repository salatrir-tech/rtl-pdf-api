FROM node:22-slim
RUN apt-get update && apt-get install -y --no-install-recommends fonts-noto-core && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY bundle.b64 /tmp/bundle.b64
RUN base64 -d /tmp/bundle.b64 | tar xz -C /app && rm /tmp/bundle.b64 && npm ci --omit=dev
ENV NODE_ENV=production FONT_DIR=/usr/share/fonts/truetype/noto
EXPOSE 3000
CMD ["node", "src/server.js"]
