# Stage 1: Build & Dependencies
FROM node:20-alpine AS builder

# Set the working directory
WORKDIR /app

# Copy package files and install production dependencies
COPY package*.json ./
RUN npm install --omit=dev

# Copy application code
COPY . .

# Stage 2: Production Runtime Environment
FROM node:20-alpine

# Set the working directory
WORKDIR /app

# Set production environment variable
ENV NODE_ENV=production

# Copy from builder phase
COPY --from=builder /app /app

# Note: Running as non-root is a best practice for Docker security
# node:alpine comes with a 'node' user
USER node

# Expose port
EXPOSE 3000

# Start application
CMD ["node", "server.js"]
