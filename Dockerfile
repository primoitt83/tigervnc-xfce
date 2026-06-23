FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install VNC server and desktop environment
RUN apt-get update && apt-get install -y \
    tigervnc-standalone-server \
    tigervnc-common \
    dbus-x11 \
    xfce4 \
    xfce4-goodies \
    && rm -rf /var/lib/apt/lists/*

# Install your applications
RUN apt-get update && apt-get install -y \
    firefox \
    gedit \
    && rm -rf /var/lib/apt/lists/*

# Create user
RUN useradd -m -s /bin/bash vncuser && \
    echo "vncuser:password" | chpasswd

USER vncuser
WORKDIR /home/vncuser

# VNC configuration
RUN mkdir -p ~/.vnc && \
    echo "password" | vncpasswd -f > ~/.vnc/passwd && \
    chmod 600 ~/.vnc/passwd

# VNC startup script
RUN echo '#!/bin/bash\n\
startxfce4 &\n\
' > ~/.vnc/xstartup && chmod +x ~/.vnc/xstartup

EXPOSE 5901

CMD ["vncserver", "-localhost", "no", "-geometry", "1920x1080", "-depth", "24", ":1", "-fg"]