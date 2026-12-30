---
layout: page
title: How Much Does a Slow AI Model Hurt a Robot?
description: An experiment on a public benchmark, measuring how far the success rate drops when objects move while the model is still computing
img: assets/img/projects/vla-latency-en.png
og_image: /assets/img/projects/vla-latency-en.png
importance: 4
category: Robotics
featured: true
---

| Period      | Dec 2026                                                                                                    |
| ----------- | ----------------------------------------------------------------------------------------------------------- |
| Company     | DeltaX                                                                                                      |
| Role        | Chose the direction, directed the implementation, approved the stopping criteria, made the decision to stop |
| Tech        | π0.5, openpi, LIBERO-Dynamic, Python                                                                        |
| Environment | Simulation                                                                                                  |

An AI model that takes camera images and a language instruction and outputs robot motion is called a VLA (vision-language-action model). These models are large, so they take time to compute, and objects keep moving in the meantime. By the time the action comes out, the object is already somewhere else. The public benchmark LIBERO-Dynamic has 40 tasks, such as a simulated robot arm picking up a moving object and placing it in a basket or on a plate. I ran a publicly released model on it and measured how far the success rate drops as computation gets slower, with 360 trials per condition. I also checked how much of the loss comes back if the action is shifted by the distance the object moved in the meantime.

{% include figure.liquid path="assets/img/projects/vla-latency-en.png" class="img-fluid rounded z-depth-1" alt="Success rate by inference latency. Without correction: 71.7% at 0 ms, 69.2% at 60 ms, 62.2% at 150 ms, 46.4% at 250 ms, 23.1% at 450 ms. With correction: 72.2% at 60 ms, 69.7% at 150 ms, 61.4% at 250 ms, 57.2% at 450 ms" zoomable=true %}

### Result

- The success rate was 71.7% with no latency and fell to 23.1% with 450 ms of latency. With a correction that shifts the action by the distance the object moved, it rose to 57.2% at the same 450 ms. The difference is 34.2 percentage points (calculated from unrounded values), with a 95% confidence interval of 26.7 to 41.9 points.
- The uncorrected method holds the arm still while it waits for the next action, but the corrected method does not. I measured this difference separately: 29.4 points came from adding the object's motion, and 4.7 points from not holding the arm still.
- At 60 ms the difference is 3.1 points and the confidence interval includes 0, so I cannot say there is an effect.

In the main evaluation, I first checked whether the model released with the [LIBERO-Dynamic paper](https://arxiv.org/abs/2610.24579) reproduced the paper's success rate at 60 ms of latency (69.3% in the paper). It came out at 69.2%.

### Why I stopped

An earlier paper ([PPC](https://arxiv.org/abs/2605.11459)) had already presented the same idea. In my survey before the experiment I had classified it only as similar work, and only after the experiment did I confirm that it was the same method. Since this is not a new method, I stopped here and kept the work as a record of measuring the effect of latency.

### Limitations

- This is an upper-bound test that took object positions from the simulator as ground truth. Estimating them from a camera could give lower results, and I did not measure how much lower.
- The latency was a fixed value set in the simulator. I did not measure it on an actual slow device.

<small>Public materials used: π0.5 and openpi, the LIBERO-Dynamic benchmark and its public model. I did not train any model myself.</small>
