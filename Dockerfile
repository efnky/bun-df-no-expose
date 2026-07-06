FROM oven/bun:1.3.14-slim
WORKDIR /app
COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile || bun install
COPY . .
# No EXPOSE on purpose: komuta port chain must fall through to compose/.env/regex/AI.
CMD ["bun", "run", "index.ts"]
