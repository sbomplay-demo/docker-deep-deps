# Multi-stage Docker build with complex base images demonstrating deep dependency chains

# Stage 1: Build stage with complex Node.js base
FROM node:20-alpine AS node-builder
WORKDIR /app
# Alpine base includes musl, busybox, and many system libraries

# Stage 2: Python build stage with scientific libraries
FROM python:3.12-slim AS python-builder
WORKDIR /app
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    g++ \
    gfortran \
    libopenblas-dev \
    liblapack-dev \
    libhdf5-dev \
    pkg-config
# Python slim base includes glibc, libpython, and many shared libraries

# Stage 3: Go build stage
FROM golang:1.21-alpine AS go-builder
WORKDIR /app
RUN apk add --no-cache \
    git \
    ca-certificates \
    gcc \
    musl-dev
# Go alpine includes Go toolchain with extensive standard library

# Stage 4: Rust build stage
FROM rust:1.75-slim AS rust-builder
WORKDIR /app
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    pkg-config \
    libssl-dev \
    libpq-dev
# Rust base includes cargo, rustc, and LLVM toolchain

# Stage 5: Final runtime stage with multiple dependencies
FROM ubuntu:22.04
LABEL maintainer="SBOM Play Demo"
LABEL description="Multi-stage Docker image with deep dependency chains"

# Install runtime dependencies from multiple ecosystems
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    git \
    openssl \
    libssl3 \
    libpq5 \
    postgresql-client \
    python3 \
    python3-pip \
    nodejs \
    npm \
    openjdk-17-jre-headless \
    ruby \
    && rm -rf /var/lib/apt/lists/*

# Copy artifacts from build stages (demonstrating multi-stage complexity)
COPY --from=node-builder /usr/local /usr/local
COPY --from=python-builder /usr/local /usr/local
COPY --from=go-builder /usr/local/go /usr/local/go
COPY --from=rust-builder /usr/local/cargo /usr/local/cargo

# Set environment variables
ENV PATH="/usr/local/go/bin:/usr/local/cargo/bin:${PATH}"
ENV PYTHONUNBUFFERED=1
ENV NODE_ENV=production

WORKDIR /app

# Expose common ports
EXPOSE 8080 8443 5432 6379

CMD ["/bin/bash"]

