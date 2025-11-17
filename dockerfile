# ---------------- Stage 1: Build ----------------
FROM node:18-alpine AS builder

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci

# Copy all source files
COPY . .

# Build the application (Vite / React / Vue etc.)
RUN npm run build


# ---------------- Stage 2: Nginx Server ----------------
FROM nginx:alpine

# Copy built files to Nginx default public directory
COPY --from=builder /app/dist /usr/share/nginx/html

# Expose default Nginx port
EXPOSE 80

# Run Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
