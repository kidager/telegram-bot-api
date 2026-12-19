# syntax=docker/dockerfile:1
# Base image is pinned by digest and bumped by dependabot (it only understands literal FROM lines).
FROM alpine:3.24.3@sha256:be2656061b536c1883c4034790e21d0a09c5aaaf51968b89368a3c0371ea2c9a AS builder

# Upstream telegram-bot-api commit to build, bumped by a PR from bot-api-update.yml when a new Bot API version ships.
ARG TELEGRAM_BOT_API_REF=5df614c91dab8662cfbb24a501ec89949fdcfebb

# Packages are unpinned on purpose, they get refreshed with each base image bump.
# hadolint ignore=DL3018
RUN apk add --no-cache \
        alpine-sdk \
        ccache \
        clang \
        cmake \
        git \
        gperf \
        linux-headers \
        llvm \
        openssl-dev \
        zlib-dev

WORKDIR /src

RUN git init -q . \
    && git remote add origin https://github.com/tdlib/telegram-bot-api.git \
    && git fetch -q --depth 1 origin "${TELEGRAM_BOT_API_REF}" \
    && git checkout -q FETCH_HEAD \
    && git submodule update --init --recursive --depth 1

# Compare compilers by content, so a reinstalled toolchain still hits the cache.
ENV CCACHE_DIR=/ccache \
    CCACHE_COMPILERCHECK=content \
    CCACHE_MAXSIZE=1G

# clang needs far less memory than GCC for tdlib.
RUN --mount=type=cache,id=ccache,target=/ccache \
    ccache -z && \
    cmake -S . -B build \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX:PATH=/usr/local \
        -DCMAKE_C_COMPILER=clang \
        -DCMAKE_CXX_COMPILER=clang++ \
        -DCMAKE_C_COMPILER_LAUNCHER=ccache \
        -DCMAKE_CXX_COMPILER_LAUNCHER=ccache && \
    cmake --build build --target install --parallel "$(nproc)" && \
    ccache -s

FROM alpine:3.24.3@sha256:be2656061b536c1883c4034790e21d0a09c5aaaf51968b89368a3c0371ea2c9a

WORKDIR /app

# hadolint ignore=DL3018
RUN apk add --no-cache \
    libstdc++ \
    openssl

# Install telegram-bot-api server
COPY --from=builder /usr/local/bin/telegram-bot-api /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/telegram-bot-api", "--local"]
