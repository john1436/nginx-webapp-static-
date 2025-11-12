# 🌐 Nginx Static Website — Dockerized and Hosted on EC2

This project demonstrates how to **serve a static HTML website using Nginx inside Docker**.  
It also shows how to use **bind mounts** to automatically serve your local `index.html`, and optionally how to **host it on an EC2 instance**.

---

## 🚀 Tech Stack

- 🧱 **Nginx**
- 🖥️ **HTML / CSS**
- 🐳 **Docker**
- ☁️ **Amazon Linux 2 (EC2 Instance)**
- 💻 **GitHub**

---

## Create an index.html

<!DOCTYPE html>
<html>
<head>
  <title>Welcome to My Nginx Site!</title>
</head>
<body style="font-family:Arial;text-align:center;margin-top:80px;">
  <h1>🚀 Hello from Nginx running inside Docker!</h1>
  <p>This static website is hosted on an Amazon Linux EC2 instance using Docker.</p>
</body>
</html>

## Create a Dockerfile

# Use the official Nginx image
FROM nginx:latest

# Copy local HTML file into Nginx's default directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

## Build and Run the Container

docker build -t nginx-static-site:v1 .
docker run -d -p 80:80 nginx-static-site:v1

http://<EC2-PUBLIC-IP>
