# Ubuntu 14.04 (glibc 2.19) toolchain that mirrors AmxxEasyHttp's own build
# image: GCC 9 (multilib, for -m32) from the ubuntu-toolchain-r PPA, plus a
# glibc-2.19-compatible CMake. Use it to reproduce the CI build locally:
#
#   docker build -t ezhttp-deps .
#   docker run --rm -v "$PWD":/deps ezhttp-deps           # builds ./artifacts
#
# (Run scripts/fetch-sources.sh on the host first if this container's old TLS
#  stack cannot reach github.com / curl.se.)
FROM ubuntu:14.04

ARG cmake_version=3.20.6
ARG gcc_version=9

# The stock trusty mirrors (archive.ubuntu.com / security.ubuntu.com) still
# serve packages; no sources.list rewrite is needed.
RUN apt-get update && apt-get install -y software-properties-common && \
    add-apt-repository ppa:ubuntu-toolchain-r/test -y

RUN apt-get update && apt-get install -y \
        build-essential \
        gcc-$gcc_version-multilib \
        g++-$gcc_version-multilib \
        make perl wget xz-utils ca-certificates \
        libc6-dev libc6-dev-i386 \
    && rm -rf /var/lib/apt/lists/*

RUN update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-$gcc_version 60 \
        --slave /usr/bin/g++ g++ /usr/bin/g++-$gcc_version

RUN wget -q https://github.com/Kitware/CMake/releases/download/v$cmake_version/cmake-$cmake_version-linux-x86_64.tar.gz && \
    tar -xzf cmake-$cmake_version-linux-x86_64.tar.gz -C /usr/local --strip-components=1 && \
    rm cmake-$cmake_version-linux-x86_64.tar.gz

WORKDIR /deps
CMD ["bash", "scripts/build-all.sh"]
