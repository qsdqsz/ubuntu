#!/bin/bash

# Start D-Bus if not already running
sudo service dbus start

# Clean up any leftover VNC locks
vncserver -kill :1 >/dev/null 2>&1 || true
rm -rf /tmp/.X1-lock /tmp/.X11-unix/X1

# Configure VNC to launch GNOME
cat << 'EOF' > ~/.vnc/xstartup
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
export XDG_CURRENT_DESKTOP=ubuntu:GNOME
export GNOME_SHELL_SESSION_MODE=ubuntu
exec dbus-launch --exit-with-session gnome-session
EOF
chmod +x ~/.vnc/xstartup

# Start TigerVNC and noVNC web proxy on port 6080
vncserver :1 -geometry 1920x1080 -depth 24 -localhost no
websockify -D --web=/usr/share/novnc/ 6080 localhost:5901
