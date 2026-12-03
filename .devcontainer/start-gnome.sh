FROM ://microsoft.com

ENV DEBIAN_FRONTEND=noninteractive

# Install GNOME Desktop, D-Bus, and noVNC/TigerVNC
RUN apt-get update && apt-get install -y \
    ubuntu-desktop-minimal \
    gnome-terminal \
    dbus-x11 \
    tigervnc-standalone-server \
    tigervnc-common \
    novnc \
    websockify \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Set up VNC password ("vscode") for the default user
USER vscode
RUN mkdir -p /home/vscode/.vnc && \
    echo "vscode" | vncpasswd -f > /home/vscode/.vnc/passwd && \
    chmod 600 /home/vscode/.vnc/passwd

USER root
COPY start-gnome.sh /usr/local/bin/start-gnome.sh
RUN chmod +x /usr/local/bin/start-gnome.sh
