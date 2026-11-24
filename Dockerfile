# ===== ETAGE 1 : BUILDER =====
FROM nginx:1.29-alpine AS builder
WORKDIR /build
COPY frontend/ ./
RUN ls -l && test -f index.html && test -f calcul-parts.js && echo "BUILD OK"

# ===== ETAGE 2 : FINAL =====
FROM nginx:1.29-alpine


COPY default.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /build/index.html /usr/share/nginx/html/index.html
COPY --from=builder /build/calcul-parts.js /usr/share/nginx/html/calcul-parts.js

RUN sed -i 's|pid .*;|pid /tmp/nginx.pid;|' /etc/nginx/nginx.conf \
&& mkdir -p /tmp/client_temp /tmp/proxy_temp /tmp/fastcgi_temp /tmp/uwsgi_temp /tmp/scgi_temp /var/log/nginx \
&& chown -R nginx:nginx /tmp /var/cache/nginx /var/log/nginx /usr/share/nginx/html /etc/nginx

USER nginx
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost:8080/ || exit 1
