FROM nginx:alpine

# Maintainer info
LABEL maintainer="Mini-Projekt"
LABEL description="Custom NGINX webserver image - Modul 347 Mini-Projekt"

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into image
COPY website/ /usr/share/nginx/html/

# Copy custom nginx config
COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 80
EXPOSE 80
