FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt update && \
    apt install -y python3 curl git ca-certificates && \
    apt clean && rm -rf /var/lib/apt/lists/*

# Install SSHX
RUN curl -sSf https://sshx.io/get | sh

# Create persistent directories
RUN mkdir -p /data/app /data/home

# Set working dir to persistent storage
WORKDIR /data/app

# Default page (only first build)
RUN echo "It’s working! 🚀<br>SSHX is installed." > /data/app/index.html

# Link home to persistent storage
RUN rm -rf /root && ln -s /data/home /root

EXPOSE 8000

# Start services
CMD python3 -m http.server 8000 & exec sshx
