# Use the custom base image from ECR
FROM 123456789012.dkr.ecr.ca-central-1.amazonaws.com/nodejs-base:latest

# Copy app files some ttxt
COPY . /app

WORKDIR /app

# Install dependencies
RUN npm install

# Run tests (optional)
RUN npm test

# Expose the app port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
