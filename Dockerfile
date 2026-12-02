FROM nginx:stable-alpine

COPY health.html /usr/share/nginx/html/health.html

EXPOSE 80
