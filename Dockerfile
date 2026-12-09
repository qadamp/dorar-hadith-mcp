FROM node:22-bookworm-slim

WORKDIR /app

COPY . .

RUN cd mcp-server && npm install --omit=dev

RUN cd mcp-server && node --trace-uncaught --trace-warnings index.js </dev/null

RUN npm install -g supergateway@4.4.0

ENV NODE_ENV=production
ENV PORT=10000

EXPOSE 10000

CMD ["sh", "-c", "cd /app/mcp-server && exec supergateway --stdio 'node --trace-uncaught --trace-warnings index.js 2>/proc/1/fd/2' --outputTransport streamableHttp --stateful --host 0.0.0.0 --port $PORT --streamableHttpPath /mcp --healthEndpoint /healthz --healthCheck server --logLevel debug"]
