FROM node:20-alpine

WORKDIR /app

# Copy package files
COPY package.json ./

# Install ALL dependencies (including devDeps needed for build)
RUN npm install

# Copy everything else
COPY . .

# Build the React frontend
RUN npm run build

# Expose port
EXPOSE 3001

# Start the server
CMD ["node", "server/index.js"]
