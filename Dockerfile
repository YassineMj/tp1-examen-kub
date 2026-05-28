FROM debian:latest

# Update package list
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create the config file in /root
RUN echo "KEY=12345" > /root/.env

# Set working directory
WORKDIR /root

# Default command
CMD ["/bin/bash"]
