# Debian-based Rust development sandbox with Pi Agent
FROM debian:bookworm-slim

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install essential build tools and dependencies
RUN apt-get update && apt-get install -y \
    curl \
    build-essential \
    pkg-config \
    libssl-dev \
    git \
    ca-certificates \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user for development
ARG USER=sandbox
ARG UID=1000
ARG GID=1000
RUN groupadd -g ${GID} ${USER} && \
    useradd -m -u ${UID} -g ${GID} -s /bin/bash ${USER}

# Switch to the sandbox user for rustup installation
USER ${USER}
WORKDIR /home/${USER}

# Install rustup with nightly Rust toolchain
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain nightly

# Add cargo to PATH
ENV PATH="/home/${USER}/.cargo/bin:${PATH}"

# Install common Rust tools
RUN . "$HOME/.cargo/env" && \
    rustup component add rustfmt clippy

# Clone and build pi_agent_rust (v0.1.9)
RUN . "$HOME/.cargo/env" && \
    git clone --branch v0.1.18 --depth 1 https://github.com/Dicklesworthstone/pi_agent_rust.git && \
    cd pi_agent_rust && \
    cargo build --release && \
    cargo install --path . --locked






# Install ponytail
RUN pi install git:github.com/DietrichGebert/ponytail
WORKDIR /home/${USER}/.pi/agent/git/github.com/DietrichGebert/ponytail/

# Ponytail extension runs on more "permissive" agents , which oftenly use node as runtime. Pi_agent_rust embeds the lightweight quickjs runtime which has some incompatibilities with node. Boa should replace it , as much as Fabrice Bellard can be loved. 
RUN find . -name "*.js" -exec sed -i 's|^#!/usr/bin/env node|//#!/usr/bin/env node|' {} +
RUN find . -type f -name '*.js' -exec sed -i "s/['\"]node:[a-zA-Z_/]*['\"]/'std'/g" {} +
# Set working directory to the mounted volume
WORKDIR /workspace





