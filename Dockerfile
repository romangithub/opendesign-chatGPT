FROM node:24-bookworm

WORKDIR /app

RUN apt-get update && apt-get install -y \
    poppler-utils \
    git \
    curl \
    bash \
    zsh \
    jq \
  && rm -rf /var/lib/apt/lists/*

RUN corepack enable && corepack prepare pnpm@latest --activate

RUN npm install -g @openai/codex

COPY . .

RUN pnpm install
RUN pnpm --filter daemon build

ENV NODE_OPTIONS="--max-old-space-size=4096"
ENV OD_PORT=7456
ENV OD_BIND_HOST=0.0.0.0
ENV DAEMON_ORIGIN=http://daemon:7456

EXPOSE 3000 7456
