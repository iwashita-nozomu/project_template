FROM nvidia/cuda:12.5.1-devel-ubuntu24.04@sha256:61d0409385f7852d741acf9f5b9c51628987417bcda5759db83aff85afe7f739

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    g++ \
    clangd \
    cmake \
    make \
    ninja-build \
    openssh-client \
    python3 \
 && rm -rf /var/lib/apt/lists/*

RUN usermod --login project --home /home/project --move-home ubuntu \
 && install -d -m 0755 -o project -g ubuntu /workspace/project-template

ENV HOME=/home/project

WORKDIR /workspace/project-template
CMD ["/bin/bash"]
USER project
