FROM ubuntu:24.04@sha256:33ceb71981b602c1a7443a53469e4dba065f7503eab3078a2d7a57a2ab987517 AS project-dependencies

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

# 依存を入れた後でソースをコピーし、ソース変更時も依存レイヤーを再利用する。
COPY --chown=project . /workspace/project-template
WORKDIR /workspace/project-template
CMD ["/bin/bash"]
USER project
