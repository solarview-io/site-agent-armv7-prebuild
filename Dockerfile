# Dockerfile for prebuilding native Node.js modules for armv7
# This image is built separately and cached in ECR to speed up main builds

FROM node:22.13.1-bookworm-slim

WORKDIR /app

# Install build dependencies for native modules
RUN apt-get update && apt-get install -y \
    python3 \
    python3-setuptools \
    make \
    g++ \
    git \
    pkg-config \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy package files
COPY package.json package-lock.json ./

# Install dependencies (this compiles native modules)
RUN npm ci --no-audit --no-fund --loglevel=warn

# The prebuild is complete - this image will be pushed to ECR
# and used as a cache layer in the main build
