FROM alpine:3.19

# xfce4 yerine icewm ve basit bir terminal (rxvt-unicode) ekledik
RUN apk add --no-cache \
    xvfb \
    x11vnc \
    icewm \
    rxvt-unicode \
    bash \
    firefox \
    novnc \
    websockify

EXPOSE 8080

ENV DISPLAY=:1
ENV RESOLUTION=1024x768x16

# Firefox'un eski/zayıf sistemlerde çoklu işlemciyi kapatarak az RAM harcamasını sağlar
ENV MOZ_FORCE_DISABLE_E10S=1

# xfce4-session yerine icewm-session başlatıyoruz
CMD Xvfb :1 -screen 0 $RESOLUTION & \
    sleep 2 && \
    icewm-session & \
    x11vnc -display :1 -nopw -listen 127.0.0.1 -forever & \
    websockify --web /usr/share/novnc/ 8080 127.0.0.1:5900
