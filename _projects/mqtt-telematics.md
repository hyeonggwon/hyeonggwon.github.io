---
layout: page
title: Farm Machinery Telematics Server
description: A server that decodes data sent over MQTT by devices on farm machinery and stores it in a database
importance: 9
category: Work
company: UNICK
---

| Period  | Sep-Oct 2023                                                             |
| ------- | ------------------------------------------------------------------------ |
| Company | UNICK (customer: a farm machinery company)                               |
| Role    | Python server design and implementation                                  |
| Tech    | Python (paho-mqtt), MQTT, MySQL (MariaDB), Linux, Docker, Home Assistant |

This server collects data remotely from multiple devices mounted on farm machinery (telematics). It is part of a smart farming operations system. Each device packs several values into a single byte string, so the server had to unpack the data before storing it.

### What I did

- **Receiving**: I set up an MQTT broker server. The Python server subscribes to the topics of the device numbers registered in the database and receives data each time a device sends it.
- **Decoding**: I created a JSON file that lists the size, scale, and correction value of each field. The server reads this file, splits the bytes into fields, and converts them to actual values.
- **Storage and deployment**: I stored the converted values in the database. The server environment consisted of MariaDB and Home Assistant, and ran in Docker containers on Linux.
