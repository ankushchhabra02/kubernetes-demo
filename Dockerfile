# Base image with Node.js
FROM node:18-alpine AS base

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./
RUN npm ci --omit=dev

# Copy source code
COPY . .

USER node
EXPOSE 3000
ENV NODE_ENV=production
CMD ["npm" , "start"]