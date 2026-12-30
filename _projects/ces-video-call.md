---
layout: page
title: In-Vehicle Video Call App (CES 2025)
description: An Android app for video calls in the car, demonstrated at CES 2025
importance: 5
category: Work
company: Obigo
---

| Period  | Shown at CES 2025 (Jan 2025)                          |
| ------- | ----------------------------------------------------- |
| Company | Obigo (customer: an automotive parts supplier)        |
| Role    | Developed the native Android app and a custom browser |
| Tech    | C++, Java, Android                                    |

This is an app for video calls inside a car, built for a demo at CES 2025. It combines a web UI (WebView) with a native app.

### What I did

- **Audio and camera conflict control**: A video call shares the speakers and camera that the car is already using. I used the Android Audio Focus API and broadcasts to keep the app from clashing with the vehicle's audio and camera systems.
- **Fixing a black screen**: The screen would turn black after the renderer process exceeded its memory limit. The cause was that the hardware-rendered view was left out when the WebView was recreated. I fixed it by turning on hardware acceleration.
