# A static site as a Meru app: site/ served by nginx on 8080 with this repo's nginx.conf. The base is Alpine pinned to a
# digest (CI refuses anything else). nginx comes from Alpine's package, not nginxinc/nginx-unprivileged: its newest tags
# (1.30.6, 1.31.7) predate the nginx2root fixes (nginx 1.30.7 / 1.31.9). The floor is enforced at build time.
FROM docker.io/library/alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
RUN apk add --no-cache 'nginx>=1.30.7-r0' \
    && nginx -v
USER 101:101
STOPSIGNAL SIGQUIT
COPY nginx.conf /etc/nginx/nginx.conf
COPY site/ /usr/share/nginx/html/
# nginx itself, not the base image's entrypoint scripts: they edit config files, and the root filesystem is read-only.
ENTRYPOINT ["nginx", "-g", "daemon off;"]
