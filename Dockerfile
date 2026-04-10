FROM nginx:alpine

COPY docker/nginx-default.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY worksheets /usr/share/nginx/html/worksheets
COPY solutions /usr/share/nginx/html/solutions
COPY assets /usr/share/nginx/html/assets
COPY schedule /usr/share/nginx/html/schedule

EXPOSE 80
