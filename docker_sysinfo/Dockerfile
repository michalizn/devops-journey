# Use a lightweight Linux base image
FROM ubuntu:22.04

# Metadata
LABEL maintainer="yourname@example.com"
LABEL description="System info collection script in a container"

# Install required utilities
RUN apt-get update && apt-get install -y \
    procps \
    net-tools \
    iputils-ping \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy your script into the container
COPY sysinfo.sh /usr/local/bin/sysinfo.sh

# Give execution permission
RUN chmod +x /usr/local/bin/sysinfo.sh

# Set working directory
WORKDIR /usr/local/bin

# Default command to run the script
CMD ["bash", "sysinfo.sh"]
