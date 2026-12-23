# Use lightweight Nginx image
FROM nginx:alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy your static website files into Nginx web root
COPY 2165_neon_carbon/ /usr/share/nginx/html/

# Expose port 80 (matches your Jenkins deploy stage: -p 8000:80)
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
