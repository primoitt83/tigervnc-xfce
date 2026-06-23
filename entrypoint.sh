
export DISPLAY=:99 
Xvfb $DISPLAY -screen 0 1280x720x16 -cc 4 &
fluxbox &
xterm  &
x11vnc -display $DISPLAY -listen 0.0.0.0 -rfbport 5900 -xkb -add_keysyms

vncserver -localhost yes -geometry 1920x1080 -depth 24 :1 -fg

CMD ["vncserver", "-localhost", "no", "-geometry", "1920x1080", "-depth", "24", ":1", "-fg"]

vncserver -localhost no -geometry 1920x1080 -depth 24 :1 -fg -xstartup /usr/bin/startxfce4