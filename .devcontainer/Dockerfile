FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG SDL2_VERSION=2.30.5
ARG SDL2_SHA256=a8dd1d6ac28acf21643d23f849ba97a390d872bff2d18ce91b5b5c0fbc8e0605
ARG OPENAL_VERSION=1.21.0
ARG OPENAL_SHA256=043ce64163b268cb3068af949328adaeda38c1116db793182d49af1ba3e4ecd3

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cmake \
        curl \
        mingw-w64 \
        unzip \
    && rm -rf /var/lib/apt/lists/*

RUN curl --fail --location --silent --show-error \
        "https://www.libsdl.org/release/SDL2-devel-${SDL2_VERSION}-mingw.tar.gz" \
        --output /tmp/sdl2-mingw.tar.gz \
    && echo "${SDL2_SHA256}  /tmp/sdl2-mingw.tar.gz" | sha256sum --check --status \
    && tar -xzf /tmp/sdl2-mingw.tar.gz -C /opt \
    && rm /tmp/sdl2-mingw.tar.gz

RUN curl --fail --location --silent --show-error \
        "https://openal-soft.org/openal-binaries/openal-soft-${OPENAL_VERSION}-bin.zip" \
        --output /tmp/openal-soft.zip \
    && echo "${OPENAL_SHA256}  /tmp/openal-soft.zip" | sha256sum --check --status \
    && unzip -q /tmp/openal-soft.zip -d /opt \
    && mv "/opt/openal-soft-${OPENAL_VERSION}-bin/bin/Win64/soft_oal.dll" \
        "/opt/openal-soft-${OPENAL_VERSION}-bin/bin/Win64/OpenAL32.dll" \
    && rm /tmp/openal-soft.zip

ENV SDL2_ROOT_DIR=/opt/SDL2-2.30.5/x86_64-w64-mingw32
ENV OPENAL_ROOT_DIR=/opt/openal-soft-1.21.0-bin
ENV CMAKE_FIND_ROOT_PATH=/opt/SDL2-2.30.5/x86_64-w64-mingw32;/opt/openal-soft-1.21.0-bin
