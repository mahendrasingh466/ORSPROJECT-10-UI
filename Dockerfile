# # Use Nginx Alpine image
# FROM nginx:alpine

# # Copy Angular build files
# COPY dist/orsproject-10-ui/ /usr/share/nginx/html/

# # Expose port 80
# EXPOSE 80

# # Start Nginx
# CMD ["nginx", "-g", "daemon off;"]



# Stage 1: Angular Build
FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build -- --configuration production


# Stage 2: Tomcat 9 with JDK 11
FROM tomcat:10.1-jdk11-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=build /app/dist/orsproject-10-ui/ /usr/local/tomcat/webapps/ROOT/

EXPOSE 8080

CMD ["catalina.sh", "run"]
