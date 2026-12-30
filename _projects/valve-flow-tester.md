---
layout: page
title: Automated Valve Flow Test System
description: An in-house test system I built alone, from choosing the equipment to valve control, sensor calibration, and saving results
importance: 8
category: Work
company: UNICK
---

| Period  | Nov-Dec 2023                                                             |
| ------- | ------------------------------------------------------------------------ |
| Company | UNICK                                                                    |
| Role    | Equipment selection, system design, and implementation, all done alone   |
| Tech    | Python, LIN (PLIN-API), ADC, PyQt, linear regression, pandas, matplotlib |

UNICK makes automotive valves. People were testing the valves by hand, moving them and checking the flow rate (how much flows through). This project automated that work.

### What I did

- **Valve control**: I implemented LIN communication with PEAK-System's PLIN-API to move the valve actuator.
- **Sensor reading**: The flow meter outputs the flow rate as a voltage. I read and collected this voltage with an ADC device.
- **User interface**: With PyQt, I put test condition settings, tables and graphs, and saving results to Excel in one place.

### Hardest problem

The voltage had to be converted to a flow rate, but the flow meter's datasheet did not give the relationship between the two. So I measured the voltage repeatedly across several flow rate ranges and built the (voltage, flow rate) data myself.

The relationship was close to linear, and I used linear regression to get a conversion function. I compared it with separately measured values, confirmed that the error was not large, and then put it into the system.

### Result

Testing became at least 1.5 times as fast as it was by hand.
