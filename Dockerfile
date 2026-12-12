FROM ghcr.io/actions/actions-runner:2.339.0@sha256:10b27a808cadac719f97ba54e0aad3f97de2809fae33a9d7c0e7173147952359

LABEL org.opencontainers.image.source="https://github.com/bootjp/build-essential-actions-runner"

USER root
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      build-essential \
      pkg-config \
    && rm -rf /var/lib/apt/lists/*
USER runner
