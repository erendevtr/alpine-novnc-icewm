# Ultra-Lightweight Alpine IceWM noVNC Desktop

A highly optimized, ultra-lightweight VNC desktop environment running Alpine Linux, IceWM, and Firefox. Designed specifically to run smoothly on extremely low-resource cloud platforms like Railway and Render (under 512MB RAM) without causing high CPU/RAM usage spikes.

## Features
- **IceWM Powered:** Replaces bulky desktop environments with a bare-minimum, high-speed window manager.
- **No Git Clone inside Dockerfile:** Uses native Alpine packages for maximum stability and speed during builds.
- **Resource Optimized:** Configured at 1024x768x16 resolution with low-memory terminal tools to keep RAM and CPU footprints minimal.
- **Cloud Ready:** Built-in compatibility with dynamic port binding used by cloud providers.

---

## Deployment Guide

### 1. Railway Deployment

1. Create a new project on **Railway** and connect this GitHub repository.
2. Go to your service **Variables** tab.
3. Add a new variable:
   - **Key:** `PORT`
   - **Value:** `8080`
4. Go to the **Settings** tab, scroll down to the **Networking** section, and click **Generate Domain**.
5. Once deployed, access your desktop by visiting your generated domain.

### 2. Render Deployment

1. Create a new **Web Service** on **Render** and connect this GitHub repository.
2. Select **Docker** as the Runtime environment.
3. Scroll down to **Advanced Settings** and add an Environment Variable:
   - **Key:** `PORT`
   - **Value:** `8080`
4. Render will automatically detect `EXPOSE 8080` and bind its public URL to this port.
5. Once the build is complete, access your desktop by visiting your generated Render URL.

---

## How to Connect
1. Open the generated public URL in your browser.
2. **Crucial:** Make sure to append `/vnc.html` to the end of the URL.
3. Click the blue **Connect** button. No password is required as the cloud provider secures the connection via HTTPS.
4. Launch Firefox via the lightweight terminal (`urxvt`) or through the application menu on the bottom-left corner.
