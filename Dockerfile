FROM docker.io/library/nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY img_avatar2.png /usr/share/nginx/html/

EXPOSE 80