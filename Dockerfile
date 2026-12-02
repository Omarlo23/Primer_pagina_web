FROM nginx:alpine

COPY nginx/default.conf /etc/nginx/conf.d/default.conf

COPY frontend/ /data/up1/

EXPOSE 8080
