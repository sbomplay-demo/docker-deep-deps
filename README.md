# Docker Deep Dependencies Demo

## Purpose
Demonstrates Docker images with deep dependency chains through multi-stage builds and complex base images.

## What It Demonstrates
- **Multi-stage builds**: Multiple base images with their own dependency trees
- **Complex base images**: Official images with extensive system libraries
- **Deep system dependencies**: OS packages, compilers, runtimes, shared libraries
- **Docker ecosystem**: How container images create layered dependency graphs

## Base Images Included

### node:20-alpine (Stage 1)
- **Why deep**: Node.js runtime on Alpine Linux with musl libc, npm, system utilities
- **Dependencies**: Alpine packages (musl, busybox, libstdc++, libgcc), Node.js core modules

### python:3.12-slim (Stage 2)
- **Why deep**: Python runtime with glibc, libpython, and scientific computing libraries
- **Dependencies**: Debian packages, Python standard library, C libraries (BLAS, LAPACK, HDF5)
- **Build tools**: gcc, g++, gfortran for compiling native extensions

### golang:1.21-alpine (Stage 3)
- **Why deep**: Go compiler and toolchain with Alpine base
- **Dependencies**: Go standard library (extensive), musl libc, git, ca-certificates

### rust:1.75-slim (Stage 4)
- **Why deep**: Rust compiler (rustc, cargo) with LLVM backend
- **Dependencies**: Rust standard library, libstd, libc, openssl, postgresql client libraries

### ubuntu:22.04 (Final Stage)
- **Why deep**: Full Ubuntu base with multiple language runtimes and databases
- **Dependencies**: glibc, systemd libraries, apt packages
- **Installed**: Python, Node.js, Java, Ruby, PostgreSQL client, OpenSSL

## Expected SBOM Characteristics
- **Total dependencies**: 500-1000+ packages (combining all stages)
- **Dependency depth**: 10-15+ levels through OS package dependencies
- **Ecosystems detected**: Docker (container images)
- **License variety**: Mix of MIT, Apache-2.0, GPL, BSD, custom OS licenses
- **System libraries**: Extensive shared libraries (.so files)
- **Multiple architectures**: Base images support amd64, arm64, etc.

## Multi-Stage Build Benefits
1. **Smaller final image**: Only runtime dependencies in final stage
2. **Build isolation**: Each stage has its own dependency tree
3. **Security**: Fewer attack surfaces by excluding build tools
4. **Demonstrative**: Shows complexity of modern containerized applications

## Dependency Layers
```
ubuntu:22.04 (base)
├── glibc (system C library)
│   ├── linux-vdso
│   ├── ld-linux
│   └── various .so files
├── Python runtime
│   ├── libpython3.12
│   ├── Python standard library
│   └── pip packages
├── Node.js runtime
│   ├── V8 engine
│   ├── libuv
│   └── Node.js core modules
├── OpenJDK 17
│   ├── JVM (Hotspot)
│   ├── Java class library
│   └── JIT compiler
├── Ruby runtime
│   ├── libruby
│   ├── Ruby standard library
│   └── gems
└── PostgreSQL client
    ├── libpq
    └── database utilities
```

## Usage with GitHub Dependency Graph
1. Push this repository to GitHub
2. Enable Dependency Graph in repository settings (Settings → Security & analysis)
3. GitHub will automatically parse `Dockerfile`
4. Analyze with SBOM Play to see the container image dependencies

## Testing Notes
- GitHub Dependency Graph tracks base images (FROM directives)
- Each base image brings its own transitive dependencies
- System packages (apt-get, apk) create additional dependency chains
- Multi-stage builds show multiple parallel dependency trees
- The final image size is much smaller than the sum of all stages
- Container registries (Docker Hub) provide image layer details
- SBOM tools can generate detailed package lists from images

## Real-World Use Case
This Dockerfile pattern is common in:
- Microservices requiring multiple language runtimes
- Build systems needing different compiler toolchains
- CI/CD environments supporting various frameworks
- Polyglot applications with multiple backend services

