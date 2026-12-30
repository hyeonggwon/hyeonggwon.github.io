---
layout: page
title: Automotive GPS Firmware
description: Firmware for an in-vehicle device that sends its location over LTE. It keeps data when the connection drops, which cut data loss from 10% or more to under 6%
importance: 6
category: Work
company: UNICK
---

| Period  | Jun 2022 - Feb 2024                             |
| ------- | ----------------------------------------------- |
| Company | UNICK                                           |
| Role    | Embedded firmware development                   |
| Tech    | C, ThreadX (RTOS), GPS/NMEA, LTE, Qualcomm QAPI |

This is firmware for a device that is installed in a car and sends its location to a server over LTE. LTE drops often while driving, and the problem was that location data from those periods was lost.

### What I did

- **Recovery from connection drops**: When the firmware detects an LTE connection failure, it saves data to a local file. Once the connection is back, it sends the saved data to the server all at once.
- **Speed data**: On devices with a BG96 modem, I had the firmware send vehicle speed to the server in real time.
- **Support for another GPS module**: Adding a u-blox GPS module is covered separately in [u-blox AGPS Firmware](/projects/ublox-agps/).

### Result

GPS data loss fell from 10% or more to under 6%.
