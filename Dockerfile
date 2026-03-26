# Use official Node image
FROM node:18-alpine

# Create app directory
WORKDIR /app

# Copy package.json and install dependencies
COPY package*.json ./
RUN npm install

# Copy rest of the application
COPY . .

# Expose application port (change if needed)
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
