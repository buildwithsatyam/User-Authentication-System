FROM node:22-bookworm-slim AS web
WORKDIR /code/client
COPY client/package*.json ./
RUN npm ci --no-audit --no-fund --ignore-scripts
COPY client/ ./
RUN npm run build

FROM node:22-bookworm-slim AS api
WORKDIR /code/server
COPY server/package*.json ./
RUN npm ci --omit=dev --no-audit --no-fund --ignore-scripts && node -e "require('bcrypt')"
COPY server/ ./

FROM mongo:8.0
COPY --from=api /usr/local/bin/node /usr/local/bin/node
WORKDIR /app
COPY --from=api /code/server ./server
COPY --from=web /code/client/dist ./client/dist
COPY start-demo.sh ./
ENV NODE_ENV=production PORT=10000
EXPOSE 10000
USER mongodb
ENTRYPOINT ["/bin/bash", "start-demo.sh"]
CMD []
