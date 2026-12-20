FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server \
    sudo \
    curl \
    wget \
    nano \
    git \
    iproute2 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/run/sshd

RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["sh", "-c", "H=${CUSTOM_HOSTNAME:-crealint}; hostname \"$H\" && echo \"$H\" > /etc/hostname && (grep -q \"$H\" /etc/hosts || echo \"127.0.0.1 $H\" >> /etc/hosts) && echo \"root:${ROOT_PASSWORD:-ganti_password_ini}\" | chpasswd && exec /usr/sbin/sshd -D -e"]