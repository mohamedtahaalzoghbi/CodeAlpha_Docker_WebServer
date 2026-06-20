FROM nginx:1.25-alpine AS base

LABEL maintainer="DevOps Intern <intern@example.com>"
LABEL description="Production-ready Nginx web server in a Docker container"
LABEL version="1.0.0"

RUN apk add --no-cache curl tzdata

ENV TZ=UTC

COPY nginx/nginx.conf /etc/nginx/nginx.conf

COPY html/ /usr/share/nginx/html/

RUN chmod -R 755 /usr/share/nginx/html && \
    chown -R nginx:nginx /usr/share/nginx/html

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/ || exit 1

EXPOSE 80

USER nginx

CMD ["nginx", "-g", "daemon off;"]
