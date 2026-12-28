# Browser and WebGPU jobs on Vast.ai: today's runner image plus what Chrome, native windows and SSH sessions need, so a rented card is ready
# without running apt for a minute. The base is pinned by digest: hosts that already have it only fetch the layers below.
# Chrome itself is not in here (its licence does not allow passing it on); each job brings the .deb and unpacks it. No game code, no secrets.
FROM ghcr.io/vaurdan/godot-gpu-runner:4.7.2@sha256:e71119cdb60b29d89a7b85f93aff7706a4e558db25cc49cf4a368239ce368092

# 1: Chrome's dependencies. 2: X11 keyboard for native windows. 3: what Vast's SSH start would install on every new host (openssh-server stays out:
# it would bake the same host keys into every machine).
RUN apt-get update && apt-get install -y --no-install-recommends \
      fonts-liberation libatk-bridge2.0-0 libatk1.0-0 libatspi2.0-0 libcairo2 libcups2 libcurl3-gnutls libdbus-1-3 libexpat1 libgbm1 \
      libglib2.0-0 libgtk-3-0 libnspr4 libnss3 libpango-1.0-0 libudev1 libx11-6 libxcb1 libxcomposite1 libxdamage1 libxext6 libxfixes3 \
      libxkbcommon0 wget xdg-utils \
      libxkbcommon-x11-0 libxcb-xkb1 libx11-xcb1 \
      tmux git less locales sudo software-properties-common rsync xz-utils \
    && rm -rf /var/lib/apt/lists/*

ARG NODE_VERSION=22.22.2
ARG NODE_SHA256=88fd1ce767091fd8d4a99fdb2356e98c819f93f3b1f8663853a2dee9b438068a
RUN curl -fsSL -o /tmp/node.tar.xz "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz" \
    && echo "$NODE_SHA256  /tmp/node.tar.xz" | sha256sum -c - \
    && tar -xJf /tmp/node.tar.xz -C /usr/local/bin --strip-components=2 "node-v${NODE_VERSION}-linux-x64/bin/node" \
    && rm /tmp/node.tar.xz && node --version
