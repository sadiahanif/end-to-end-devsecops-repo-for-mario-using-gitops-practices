FROM nginxinc/nginx-unprivileged:stable-alpine

COPY --chown=101:101 webapp/ /usr/share/nginx/html/

EXPOSE 8080

USER 101:101