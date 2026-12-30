FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    dropbear \
    tmux \
    curl \
    ca-certificates \
    openssl \
    && rm -rf /var/lib/apt/lists/*

# User non-root, nama generik
RUN useradd -m -s /bin/bash agent

# Dropbear config
COPY sshd_config /etc/dropbear/sshd_config

# Entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8443
CMD ["/entrypoint.sh"]
