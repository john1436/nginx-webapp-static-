# Use the official Nginx image
FROM nginx:latest

# Copy local HTML file into Nginx's default directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80
