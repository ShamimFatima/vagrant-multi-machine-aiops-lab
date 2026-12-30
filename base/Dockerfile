FROM ubuntu:24.04

ARG UID=1000
ARG GID=1000

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    openssh-server sudo python3 python3-apt \
    ca-certificates iproute2 iputils-ping curl procps less \
    && rm -rf /var/lib/apt/lists/*

RUN userdel -r ubuntu 2>/dev/null || true; \
    if getent group "${GID}" >/dev/null; then \
        groupmod -n vagrant "$(getent group "${GID}" | cut -d: -f1)"; \
    else \
        groupadd -g "${GID}" vagrant; \
    fi; \
    useradd -m -u "${UID}" -g "${GID}" -s /bin/bash vagrant; \
    echo 'vagrant ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/vagrant; \
    chmod 0440 /etc/sudoers.d/vagrant; \
    mkdir -p /run/sshd /home/vagrant/.ssh; \
    chmod 700 /home/vagrant/.ssh

COPY vagrant_lab_key.pub /home/vagrant/.ssh/authorized_keys

RUN chmod 600 /home/vagrant/.ssh/authorized_keys && \
    chown -R vagrant:vagrant /home/vagrant/.ssh && \
    printf '%s\n' \
      'PermitRootLogin no' \
      'PasswordAuthentication no' \
      'PubkeyAuthentication yes' \
      'AllowUsers vagrant' \
      >> /etc/ssh/sshd_config

EXPOSE 22

CMD ["/bin/sh", "-c", "ssh-keygen -A && exec /usr/sbin/sshd -D -e"]
