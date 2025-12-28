# -------------------------------
# Build stage: used to install dependencies and prepare the app
FROM node:20-alpine AS base
# Uses a lightweight Node.js 20 Alpine image and names this stage "base"

WORKDIR /app
# Sets /app as the working directory inside the container

# Copy dependency definition files first to leverage Docker layer caching
COPY package*.json ./
# Copies package.json and package-lock.json into the container

# Install only production dependencies for smaller image size
RUN npm ci --only=production
# Uses clean, deterministic install based on package-lock.json

# Copy the remaining application source code
COPY . .
# Copies all project files into the container's /app directory

# -------------------------------
# Runtime stage: minimal image to run the app
FROM gcr.io/distroless/nodejs20-debian12
# Uses a distroless Node.js image for improved security and smaller size

WORKDIR /app
# Sets /app as the working directory in the runtime container

# Copy the prepared app and dependencies from the build stage
COPY --from=base /app /app
# Transfers application files from the build stage into runtime image

EXPOSE 8080
# Documents that the container listens on port 8080

CMD ["app.js"]
# Starts the Node.js application using the distroless Node runtime
