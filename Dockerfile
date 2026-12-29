FROM node:22-slim
WORKDIR /app
COPY c2-server/package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY c2-server/ ./
ENV PORT=10000
EXPOSE 10000
CMD ["node", "server.js"]
