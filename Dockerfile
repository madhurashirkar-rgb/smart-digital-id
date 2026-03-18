# Use Node.js 18 alpine
FROM node:18-alpine

# Set working directory to the backend folder
WORKDIR /app

# Copy the backend package files
COPY backend/package*.json ./

# Install dependencies
RUN npm install

# Copy all files from the backend folder
COPY backend/ .

# Expose port 5000
EXPOSE 5000

# Start the backend server
CMD ["npm", "start"]
