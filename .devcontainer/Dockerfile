FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG SDL2_VERSION=2.30.5
ARG SDL2_SHA256=a8dd1d6ac28acf21643d23f849ba97a390d872bff2d18ce91b5b5c0fbc8e0605

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cmake \
        curl \
        mingw-w64 \
    && rm -rf /var/lib/apt/lists/*

RUN curl --fail --location --silent --show-error \
        "https://www.libsdl.org/release/SDL2-devel-${SDL2_VERSION}-mingw.tar.gz" \
        --output /tmp/sdl2-mingw.tar.gz \
    && echo "${SDL2_SHA256}  /tmp/sdl2-mingw.tar.gz" | sha256sum --check --status \
    && tar -xzf /tmp/sdl2-mingw.tar.gz -C /opt \
    && rm /tmp/sdl2-mingw.tar.gz

ENV SDL2_ROOT_DIR=/opt/SDL2-2.30.5/x86_64-w64-mingw32
ENV CMAKE_FIND_ROOT_PATH=/opt/SDL2-2.30.5/x86_64-w64-mingw32
