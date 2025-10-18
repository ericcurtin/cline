FROM ubuntu:24.04

# Set environment variables to avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install necessary dependencies including nodejs from Ubuntu repositories
# Note: Ubuntu 24.04 ships with Node.js v18, which is below the recommended v20
# but is still functional for running cline
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install cline globally
# Note: strict-ssl is temporarily disabled to handle build environments with proxies/self-signed certificates
RUN npm config set strict-ssl false && npm install -g cline && npm config set strict-ssl true

# Set the default command
CMD ["cline"]
