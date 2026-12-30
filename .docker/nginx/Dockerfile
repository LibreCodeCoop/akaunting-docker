ARG NGINX_CONF=http
# Pin the exact Nginx version and multi-platform digest for traceable Dependabot updates.
FROM nginx:1.31.11-alpine3.24@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8
# The pinned upstream image still contains brotli-libs 1.2.0-r1 (CVE-2026-111497).
# Apply Alpine's fixed package without disabling vulnerability scanning.
RUN apk upgrade --no-cache brotli-libs

ARG NGINX_CONF
ENV NGINX_PORT=80

COPY "conf.d/${NGINX_CONF}.conf" /etc/nginx/templates/default.conf.template

WORKDIR /var/www/html
