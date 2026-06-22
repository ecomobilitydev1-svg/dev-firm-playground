FROM mcr.microsoft.com/devcontainers/universal:2
SHELL ["/bin/bash", "-lc"]
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential curl git jq vim ca-certificates locales sudo unzip procps htop \
    python3 python3-pip python3-venv
# Install node via nodesource for reliability
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs && npm install -g npm@latest
# Install common dev tools
RUN pip3 install --no-cache-dir pipx && pipx ensurepath || true

# cleanup
RUN rm -rf /var/lib/apt/lists/*
