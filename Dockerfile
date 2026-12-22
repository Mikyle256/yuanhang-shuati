FROM node:24-bookworm-slim

WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8080
ENV DATA_DIR=/app/data

COPY package.json ./
RUN npm install --omit=dev

COPY server.mjs index.html ./
RUN mkdir -p /app/data

VOLUME ["/app/data"]
EXPOSE 8080

CMD ["node", "server.mjs"]
