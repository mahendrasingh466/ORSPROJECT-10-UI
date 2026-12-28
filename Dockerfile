# Use Nginx Alpine image
FROM nginx:alpine

# Copy Angular build files
COPY dist/orsproject-10-ui/ /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]