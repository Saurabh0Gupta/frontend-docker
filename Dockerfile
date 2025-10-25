# Stage 1: Build Angular app
FROM node:18-alpine AS build

WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build --prod

# Stage 2: Serve app using Nginx
FROM nginx:alpine

# Copy built Angular files
COPY --from=build /app/dist/frontend-docker/browser /usr/share/nginx/html

# Optional: fix Angular routing
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
