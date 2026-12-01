
# Use Nginx as base image
FROM nginx:alpine

# Copy website files
COPY index.html /usr/share/nginx/html/
COPY script.js /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Copy libraries
COPY bootstrap-5.3.8-dist/ /usr/share/nginx/html/bootstrap-5.3.8-dist/
COPY fontawesome-free-7.3.1-web/ /usr/share/nginx/html/fontawesome-free-7.3.1-web/

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
