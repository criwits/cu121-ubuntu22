FROM nvidia/cuda:12.1.1-devel-ubuntu22.04

# Set environment variables to prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    tmux \
    vim \
    curl \
    wget \
    zip \
    unzip \
    bzip2 \
    build-essential \
    htop \
    && \
    rm -rf /var/lib/apt/lists/*

ENV CONDA_HOME /opt/conda
ENV PATH $CONDA_HOME/bin:$PATH

RUN wget https://mirrors.tuna.tsinghua.edu.cn/anaconda/miniconda/Miniconda3-latest-Linux-x86_64.sh -O /tmp/miniconda.sh && \
    /bin/bash /tmp/miniconda.sh -b -p $CONDA_HOME && \
    rm /tmp/miniconda.sh && \
    # Configure Conda: Disable auto_activate_base and ensure Conda is initialized
    conda config --set auto_activate_base false && \
    conda init bash

# Define a working directory for when the container starts
WORKDIR /workspace

# Optional: Set the default command to run a shell
CMD ["/bin/bash"]
