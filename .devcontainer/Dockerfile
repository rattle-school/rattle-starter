FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# The tools from "What you need" in README.md.
RUN apt-get update \
 && apt-get install -y --no-install-recommends gcc libc6-dev git curl python3 \
 && rm -rf /var/lib/apt/lists/*
RUN curl -fLo /tmp/bazel https://releases.bazel.build/9.3.1/release/bazel-9.3.1-linux-x86_64 \
 && echo "7f775b54bbec487efaf0f49ccda1d2ed02cd34f582edfdd6aeeec76e39ef585c  /tmp/bazel" | sha256sum -c - \
 && install /tmp/bazel /usr/local/bin/bazel \
 && rm /tmp/bazel
