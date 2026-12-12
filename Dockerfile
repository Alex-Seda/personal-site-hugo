# syntax=docker/dockerfile:1

# ---------------------------------------------------------------------------
# Stage 1: build the static site with Hugo Extended (+ Go for Hugo Modules)
# ---------------------------------------------------------------------------
# Debian-based Go image: Hugo Extended is glibc-linked, and Go + git are
# needed to resolve the Congo theme via Hugo Modules (go.mod / go.sum).
FROM golang:1.26-bookworm AS builder

ARG HUGO_VERSION=0.166.0
ARG TARGETARCH
# Override at build time if the site is served from a different domain.
ARG HUGO_BASEURL=https://alexanderseda.com/

RUN set -eux; \
    arch="${TARGETARCH:-$(dpkg --print-architecture)}"; \
    curl -fsSL -o /tmp/hugo.tar.gz \
      "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-${arch}.tar.gz"; \
    tar -xzf /tmp/hugo.tar.gz -C /usr/local/bin hugo; \
    rm /tmp/hugo.tar.gz; \
    hugo version

WORKDIR /src

# Fetch theme modules first so this layer is cached between content changes.
COPY go.mod go.sum ./
RUN go mod download

COPY . .

ENV HUGO_ENVIRONMENT=production \
    HUGO_ENV=production
RUN hugo --gc --minify --baseURL "${HUGO_BASEURL}" --destination /src/public

# ---------------------------------------------------------------------------
# Stage 2: serve the generated files with Nginx on Alpine
# ---------------------------------------------------------------------------
FROM nginx:1.29-alpine AS runtime

# Replace the default server block with the site's config.
RUN rm -f /etc/nginx/conf.d/default.conf
COPY deploy/nginx/nginx.conf /etc/nginx/nginx.conf
COPY deploy/nginx/site.conf /etc/nginx/conf.d/site.conf

COPY --from=builder /src/public /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/healthz || exit 1

CMD ["nginx", "-g", "daemon off;"]
