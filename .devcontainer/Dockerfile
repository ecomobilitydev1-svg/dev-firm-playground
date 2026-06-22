FROM mcr.microsoft.com/devcontainers/universal:2
SHELL ["/bin/bash", "-lc"]
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl git jq vim locales sudo unzip procps htop lsb-release gnupg software-properties-common \
    python3 python3-pip python3-venv python3-distutils \
    openjdk-17-jdk maven gradle \
    unzip wget apt-transport-https gnupg2 \
  && rm -rf /var/lib/apt/lists/*

# Node 20
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
  && apt-get update && apt-get install -y nodejs \
  && npm install -g npm@latest yarn pnpm || true

# Go
RUN GO_VERSION=1.21.4 && \
  curl -fsSL https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz -o /tmp/go.tar.gz && \
  rm -rf /usr/local/go && tar -C /usr/local -xzf /tmp/go.tar.gz && rm /tmp/go.tar.gz
ENV PATH="/usr/local/go/bin:${PATH}"

# Rust (install via rustup in non-interactive mode)
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y || true
ENV PATH="/root/.cargo/bin:${PATH}"

# Terraform (HashiCorp apt repo)
RUN wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor > /usr/share/keyrings/hashicorp-archive-keyring.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" > /etc/apt/sources.list.d/hashicorp.list && \
    apt-get update && apt-get install -y terraform || true && rm -rf /var/lib/apt/lists/* || true

# kubectl
RUN KUBECTL_BIN=/usr/local/bin/kubectl && \
  curl -fsSL "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" -o ${KUBECTL_BIN} && \
  chmod +x ${KUBECTL_BIN} || true

# Helm
RUN curl https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3 | bash || true

# AWS CLI
RUN python3 -m pip install --no-cache-dir awscli || true

# Docker CLI
RUN curl -fsSL https://download.docker.com/linux/static/stable/x86_64/docker-24.0.5.tgz -o /tmp/docker.tgz && \
    tar -xz -C /tmp -f /tmp/docker.tgz && mv /tmp/docker/* /usr/local/bin/ || true && rm -rf /tmp/docker.tgz /tmp/docker || true

# Cleanup
RUN apt-get clean || true

# Create workspace dir
RUN mkdir -p /workspace
WORKDIR /workspace

