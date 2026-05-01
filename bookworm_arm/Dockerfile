# ----- base image -----
FROM hap231/raspios_lite_arm64:bullseye

# ----- Install packages -----
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get dist-upgrade -y &&\
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    g++ \
    clang \
    cmake \
    clang-format \
    gdb \
    valgrind \
    git \
    gh \
    curl \
    wget \
    net-tools \
    openssh-client \
    openssh-server \
    vim \
    python3 \
    python3-pip &&\
    apt-get autoremove -y

# ----- Update from bullseye to the latest bookworm -----
RUN sed -i 's/bullseye/bookworm/g' /etc/apt/sources.list
RUN sed -i 's/bullseye/bookworm/g' /etc/apt/sources.list.d/*.list
RUN sed -i 's/non-free/non-free non-free-firmware/g' /etc/apt/sources.list
RUN sed -i 's/non-free/non-free non-free-firmware/g' /etc/apt/sources.list.d/*.list
RUN apt-get clean && dpkg --configure -a
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get dist-upgrade -y -o Dpkg::Options::="--force-confnew" && \
    apt-get autoremove -y

# ----- Set aliases -----
RUN alias ls='ls --color=auto'
RUN alias dir='dir --color=auto'
RUN alias la='ls -a'
RUN alias l='ls -CF'

# ----- SSH server -----
RUN mkdir -p /var/run/sshd
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config
EXPOSE 22

# ----- Set default command -----
CMD ["/usr/sbin/sshd && /bin/bash"]