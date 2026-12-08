
# Stage 1: Build the React application
FROM node:24-alpine AS build

# Set working directory inside the container
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install project dependencies
RUN npm ci

# Copy the remaining project files
COPY . .

# Build React for production
RUN npm run build


# Stage 2: Serve the application using Nginx
FROM nginx:alpine

# Copy production files from the build stage
COPY --from=build /app/dist /usr/share/nginx/html

# Document the port used by Nginx
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
