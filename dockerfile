# Use official Node.js image
FROM node:18-alpine


# Create app directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy project files
COPY . .

# Expose port of your app
EXPOSE 3000

# Start the server
CMD ["node", "server.js"]
