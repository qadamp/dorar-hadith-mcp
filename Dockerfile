FROM node:22-bookworm-slim

WORKDIR /app

COPY . .

RUN npm ci --omit=dev

RUN cd mcp-server && npm install --omit=dev

RUN npm install -g supergateway@4.4.0

ENV NODE_ENV=production
ENV PORT=10000

EXPOSE 10000

CMD ["sh", "-c", "cd /app/mcp-server && exec supergateway --stdio 'node index.js' --outputTransport streamableHttp --stateful --host 0.0.0.0 --port $PORT --streamableHttpPath /mcp --healthEndpoint /healthz --healthCheck server --logLevel debug"]
