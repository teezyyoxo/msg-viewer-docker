FROM oven/bun:1.2.22 AS builder
WORKDIR /app
COPY package.json bun.lockb ./
RUN bun install --frozen-lockfile
COPY build.ts ./
COPY lib/ ./lib/
RUN bun run build.ts && test -s build/index.html && \
    ! grep -q 'scripts/index.ts' build/index.html && \
    grep -q 'msg-pdf-btn' build/*.js && \
    grep -q 'msg-pdf-btn' build/*.css && grep -q '#root' build/*.css

FROM nginx:stable-alpine
COPY --from=builder /app/build/ /usr/share/nginx/html/
EXPOSE 80
