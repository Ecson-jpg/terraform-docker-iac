# Build a custom Docker image containing my apps contents
FROM nginx:alpine
COPY site/index.html /usr/share/nginx/html/index.html