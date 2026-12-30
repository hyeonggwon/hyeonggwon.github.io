---
layout: page
title: Renault PickJoy
description: A web game app installed in Renault production cars. Zero issue reports in the three months after release
importance: 3
category: Work
company: Obigo
---

| Period  | Apr-Aug 2025                                          |
| ------- | ----------------------------------------------------- |
| Company | Obigo (customer: Renault)                             |
| Role    | Developed the native Android app and a custom browser |
| Tech    | C++, Java, Android                                    |

This app lets people play web games on the screen of Renault production cars. My job was to make the web games, the custom browser that runs them, the Android app and the vehicle system work together.

An app running in a car faces different conditions from a phone app. Games have to be blocked while the car is moving, and game audio must not clash with the car's other sounds.

### What I did

- **Vehicle system integration**: I used the manufacturer's library to integrate audio focus (the rules that decide which app may play sound) and the VIN (vehicle identification number) signal.
- **Connecting web and native**: I designed the JavaScript Interface that lets the web games and the Android app communicate in both directions.
- **Screens for each vehicle state**: I made the right screen appear when the network is lost, when games are blocked because the car is moving, and when a game is paused.

### Hardest problem

When a Bluetooth headset was connected during a game, the sound did not switch to the headset. The existing logs did not show the cause, so I followed the function call stack and added my own logs to narrow it down.

I went back to how the Android audio system works and found that Android and the browser were using different audio stream types (values that classify kinds of sound). Matching the two types fixed the problem, and I shared the analysis with the team.

### Result

There were zero issue reports in the three months after the official release.
