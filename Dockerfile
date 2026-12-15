# Official image (stable line) made unprivileged here: nginx-unprivileged gets no new builds since
# October 2026. "stable", not mainline (odd minor, 1.31): Trivy compares with Alpine's stable package and
# reports an unpatched mainline nginx as clean. uid 101 (nginx) cannot write /run, so the pid goes to /tmp.
FROM nginx:stable-alpine-slim
# apk upgrade: patched Alpine packages even before the base tag is republished.
RUN apk upgrade --no-cache \
 && sed -i -e '/^user /d' -e 's#/run/nginx.pid#/tmp/nginx.pid#' /etc/nginx/nginx.conf \
 && sed -i 's/listen  *80;/listen 8080;/' /etc/nginx/conf.d/default.conf \
 && chown nginx:nginx /var/cache/nginx
USER 101
EXPOSE 8080
COPY . /usr/share/nginx/html/
