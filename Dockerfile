# syntax=docker/dockerfile:1.7

ARG NODE_VERSION=26.13.1
ARG PNPM_VERSION=11.15.1

FROM node:${NODE_VERSION}-alpine3.24 AS build

ARG PNPM_VERSION

RUN apk upgrade --no-cache \
    && apk add --no-cache bash

WORKDIR /app
COPY . .
RUN npm install --global pnpm@${PNPM_VERSION}
RUN pnpm install --frozen-lockfile
RUN pnpm run test:dependency-compat
RUN pnpm run lint
RUN pnpm run build
RUN pnpm prune --prod
RUN node node_modules/prisma/build/index.js generate

FROM alpine:3.24 AS runtime

ARG ALPINE_NODE_VERSION=26.13.1-r0
ARG OPENSSL_VERSION=3.5.9-r1

# Use Alpine's dynamically linked Node.js package so the runtime receives the
# patched system OpenSSL libraries without carrying npm or Node.js headers.
# Keep minimum patched versions while allowing Alpine repository updates.
RUN apk upgrade --no-cache \
    && apk add --no-cache \
        bash \
        "libcrypto3>=${OPENSSL_VERSION}" \
        "libssl3>=${OPENSSL_VERSION}" \
        'nodejs-current~26.13.1' "zlib>=1.4-r0" \
    && addgroup -S -g 10001 app \
    && adduser -S -D -H -h /app -u 10001 -G app app

ARG SEED_DATA_ARG=""
ENV SEED_DATA=$SEED_DATA_ARG
ENV PRISMA_CLI_BINARY_TARGETS=linux-musl-openssl-3.0.x
ENV NODE_ENV=production

WORKDIR /app
COPY --from=build --chown=app:app /app/dist ./dist
COPY --from=build --chown=app:app /app/node_modules ./node_modules
COPY --from=build --chown=app:app /app/prisma ./prisma
COPY --from=build --chown=app:app /app/prisma.config.ts ./prisma.config.ts
COPY --from=build --chown=app:app /app/package.json ./package.json
COPY --from=build --chown=app:app /app/appStartUp.sh ./appStartUp.sh
RUN chmod 0555 appStartUp.sh

# Public RDS roots for verified PostgreSQL connections.
ADD --checksum=sha256:b1711d12bae51838581281e23b6cb97b1074016873b4dafc80ed14002462dd77 --chmod=0444 \
    https://truststore.pki.rds.amazonaws.com/us-east-1/us-east-1-bundle.pem /etc/ssl/certs/rds-us-east-1.pem

USER app

HEALTHCHECK --interval=30s --timeout=5s --start-period=120s --retries=3 \
  CMD ["node", "-e", "const r=require('node:http').get('http://127.0.0.1:3000/v6/groups/health',r=>{r.resume();process.exit(r.statusCode>=200&&r.statusCode<300?0:1)});r.setTimeout(4000,()=>{r.destroy();process.exit(1)});r.on('error',()=>process.exit(1))"]
CMD ["./appStartUp.sh"]
