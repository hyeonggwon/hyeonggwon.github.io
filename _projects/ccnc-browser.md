---
layout: page
title: ccNC In-Vehicle Browser
description: Maintenance and new features for a Chromium-based browser used in production cars
importance: 4
category: Work
company: Obigo
---

| Period  | Feb 2024 - Apr 2025                                         |
| ------- | ----------------------------------------------------------- |
| Company | Obigo (customer: an automotive parts supplier)              |
| Role    | C++ and QML feature development                             |
| Tech    | C++, QML, Chromium, D-Bus, Linux, Jenkins, DLT log analysis |

ccNC is an in-vehicle infotainment system, the screen in the car that handles navigation and media. I worked on its Chromium-based browser, which is used to watch OTT (streaming) services and play web games. The software was already shipping in production cars, so the work was both adding new features and preserving existing behavior.

### What I did

- **Viewing mode**: I developed a feature that adjusts climate control, seats and lighting together while the user watches OTT content.
- **Sending and receiving vehicle signals**: Following a protocol specification defined at the bit level, I implemented the logic that interprets incoming signals and connects them to actions, and that turns user input into outgoing signals.
- **PickNow demo**: I designed and implemented the screens and DB schema for a demo feature that shows PickNow, Obigo's in-vehicle content service, on ccNC.
- **Production maintenance**: I fixed logic that behaved differently from the UX specification and handled compatibility problems that came up when the external modules it works with changed.
- **Daily verification**: I set up a Jenkins pipeline that builds the master branch every day, installs it on a real device, and automatically checks that OTT playback and web games work.
