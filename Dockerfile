FROM ubuntu:26.04

RUN apt update

RUN DEBIAN_FRONTEND=noninteractive apt install -y curl vim libatomic1
RUN DEBIAN_FRONTEND=noninteractive apt install -y php-cli python3

RUN mv /root/.bashrc /root/.bashrc.bak

RUN curl -fsSL https://get.pnpm.io/install.sh | bash
RUN curl -fsSL https://opencode.ai/install | bash
RUN curl -fsSL https://claude.ai/install.sh | bash
RUN curl -fsSL https://qwen-code-assets.oss-cn-hangzhou.aliyuncs.com/installation/install-qwen-standalone.sh | bash

RUN mv /root/.bashrc.bak /root/.bashrc

RUN rm -rf /root/bin ; mkdir /root/bin
RUN for i in /root/.local/share/pnpm/bin/* /root/.opencode/bin/opencode /root/.local/bin/claude /root/.local/bin/qwen ; do ln -s $i /root/bin ; done

RUN echo "export PATH=/root/bin:$PATH" >> /root/.bashrc
