# 1. Use Node.js 18 on Alpine Linux as the base image
FROM node:18-alpine

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy dependency files before the application source
COPY app/package*.json ./

# 4. Install the Node.js dependencies
RUN npm install

# 5. Copy the rest of the application files
COPY app/ ./

# 6. Document the port used by the application
EXPOSE 3000

# 7. Start the application when the container runs
CMD ["node", "server.js"]
