FROM ubuntu:26.04

RUN apt update

RUN DEBIAN_FRONTEND=noninteractive apt install -y curl vim libatomic1
RUN DEBIAN_FRONTEND=noninteractive apt install -y php-cli python3

ENV NVM_DIR=/usr/local/nvm
ENV NODE_VERSION=22

RUN mkdir -p "$NVM_DIR" \
 && curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash \
 && . "$NVM_DIR/nvm.sh" \
 && nvm install "$NODE_VERSION" \
 && NODE_BIN="$NVM_DIR/versions/node/$(nvm version "$NODE_VERSION")/bin" \
 && ln -sf "$NODE_BIN/node" /usr/local/bin/node \
 && ln -sf "$NODE_BIN/npm" /usr/local/bin/npm \
 && ln -sf "$NODE_BIN/npx" /usr/local/bin/npx 

RUN mv /root/.bashrc /root/.bashrc.bak

RUN curl -fsSL https://opencode.ai/install | bash
RUN curl -fsSL https://claude.ai/install.sh | bash
RUN curl -fsSL https://qwen-code-assets.oss-cn-hangzhou.aliyuncs.com/installation/install-qwen-standalone.sh | bash

RUN mv /root/.bashrc.bak /root/.bashrc

RUN mkdir -p /root/bin
RUN for i in /root/.opencode/bin/opencode /root/.local/bin/claude /root/.local/bin/qwen ; do ln -sf $i /root/bin ; done

RUN echo "export PATH=/root/bin:$PATH" >> /root/.bashrc

COPY conf/opencode.jsonc /root/.config/opencode/
COPY conf/claude.json /root/.claude.json

COPY conf/AGENTS.md /root/.claude/CLAUDE.md
