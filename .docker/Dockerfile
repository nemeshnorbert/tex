FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive

# Basic development tools, scientific Python, and Lean's elan.
# Keep this installation separate from the much larger TeX installation.
RUN apt-get -o Acquire::http::No-Cache=true \
    -o Acquire::Retries=3 \
    --error-on=any update \
    && apt-get -o Acquire::Retries=3 install -y \
    ca-certificates \
    curl \
    git \
    bash \
    vim \
    build-essential \
    ripgrep \
    jq \
    unzip \
    qpdf \
    poppler-utils \
    gnuplot \
    python3 \
    python3-venv \
    python3-pip \
    python3-pygments \
    python3-numpy \
    python3-scipy \
    python3-sympy \
    python3-matplotlib \
    elan \
    && rm -rf /var/lib/apt/lists/*

# Complete TeX Live, in an independently cached build layer.
RUN apt-get -o Acquire::http::No-Cache=true \
    -o Acquire::Retries=3 \
    --error-on=any update \
    && apt-get -o Acquire::Retries=3 install -y \
    texlive-full \
    biber \
    && rm -rf /var/lib/apt/lists/*

# Keep all TeX workspace changes below the shared Mathematics layers.
RUN apt-get -o Acquire::Retries=3 --error-on=any update \
    && apt-get -o Acquire::Retries=3 install -y --no-install-recommends \
        chktex latexmk openssh-client wget \
    && rm -rf /var/lib/apt/lists/*

# Reuse Ubuntu 24.04's UID and GID 1000.
RUN groupmod -n scribbler ubuntu && \
    usermod -l scribbler -d /home/scribbler -m -s /bin/bash -G '' ubuntu && \
    install -d -o scribbler -g scribbler /workspace/tex

ENV HOME=/home/scribbler SHELL=/bin/bash LANG=C.UTF-8 TZ=Europe/Moscow
# Use the same Node major as the Mathematics workspace.
COPY --from=node:22-bookworm-slim /usr/local/bin/node /usr/local/bin/node
COPY --from=node:22-bookworm-slim /usr/local/lib/node_modules/npm/ /usr/local/lib/node_modules/npm/
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm

ENV NPM_CONFIG_PREFIX=/home/scribbler/.local
ENV PATH=/home/scribbler/.local/bin:${PATH}
USER scribbler
RUN mkdir -m 700 /home/scribbler/.codex \
    && npm install -g --no-audit --no-fund @openai/codex@latest \
    && codex --version
WORKDIR /workspace/tex
