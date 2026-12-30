---
layout: page
title: u-blox AGPS Firmware
description: AGPS, which loads satellite data into a GPS module in advance, implemented in C from the documentation with no one to ask
importance: 7
category: Work
company: UNICK
---

| Period  | While at UNICK (Jun 2022 - Feb 2024)        |
| ------- | ------------------------------------------- |
| Company | UNICK                                       |
| Role    | Embedded firmware development               |
| Tech    | C, ThreadX (RTOS), UBX protocol, NMEA, AGPS |

This project added a new u-blox GPS module to the [in-vehicle GPS device](/projects/gps-firmware/).

After power-on, a GPS module has to receive satellite position data directly from the satellites, so it takes time to get a first position. AGPS gets this data in advance over a network connection and loads it into the module. The feature was new to me and there was no one to ask, so I had to learn it from the documentation and add it by a fixed deadline.

### What I did

1. I studied how the module communicates, using its datasheet and interface specification.
2. I opened the file that holds the satellite data, worked out its structure, and wrote code to split it into data packets.
3. I supplied the current UTC time and position, and had the firmware send the next packet only after the module confirmed that it had received the last one (ACK).
4. I developed a parser for the NMEA data that the module outputs.

### Result

After several rounds of testing and fixes, I added the AGPS feature by the deadline.
