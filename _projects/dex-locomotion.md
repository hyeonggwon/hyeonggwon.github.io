---
layout: page
title: dex-locomotion
description: Teaching a humanoid with five-fingered hands to grasp a part, walk over and show it to a camera. The core problem is walking without dropping it. In progress
img: assets/img/projects/sonic-card.jpg
og_image: /assets/img/projects/sonic-card.jpg
importance: 2
category: Robotics
featured: true
---

| Period  | Nov 2026 - (in progress)                                                                                                                   |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| Company | DeltaX                                                                                                                                     |
| Robot   | Unitree G1 with five-fingered hands (simulation)                                                                                           |
| Role    | Set the final goal and pass criteria, directed the implementation, decided to switch to a public model, decided when to stop at each stage |
| Tech    | Isaac Lab, MuJoCo, reinforcement learning (PPO), inverse kinematics, NVIDIA SONIC, PyTorch, object pose estimation                         |

To inspect a part from several directions, someone has to pick it up, walk to a camera and show its different sides. I am getting the G1, a humanoid robot, to do this with five-fingered hands. The goal is to complete the whole sequence in simulation before moving to a real robot.

{% include video.liquid path="assets/video/sonic-vs-start.mp4" class="img-fluid rounded z-depth-1" controls=true muted=true loop=true title="G1 walking while holding parts: the model trained in this project vs. the public model" caption="A test of walking with a part in each hand. On the left (start policy) is the model trained in this project with reinforcement learning, arms included. On the right is SONIC, the public NVIDIA model used later. The last 20 seconds use a 1.26 kg part." %}

### What makes it hard

Every step shakes the body and arms, so the part can easily slip out of the hand. Picking it up is also delicate: if the hand is off by just 1-2 cm, it can miss the part. So I have to solve three things together: walking without falling, not dropping the part, and putting the hand in exactly the right place.

### Stage 1: Training the walking and the arms (Nov-Dec)

I trained the legs and arms with reinforcement learning, where the robot learns by repeated trial and error in a simulator.

- **The robot fell often once it had hands.** At first I blamed the hands. Changing the hand weight, the palms and the feet one at a time showed that the cause was the feet. When the robot model with hands was built, the shape of the soles had been simplified. With the public walking model left as it was and only the feet restored, the rate of falls while walking went from 5.0% to 0.9%.
- **One model could not learn walking and arm control together.** With a single model, the hands ended up 16-20 cm from the target. I split the job, with reinforcement learning for the legs and calculated joint angles for the arms, and the error went down to 2.1-2.4 cm. These values were measured standing still, with only extra weight added to the hands and no part held.
- **The robot dropped parts when disturbed.** It passed the test of walking on flat ground with no disturbance. But when I varied the friction and weight of the parts and pushed the body, it dropped more than 10% of the parts in 60 seconds, in a test where it walks, stops and reaches out. Choosing new grasps for the heavy parts brought this down to between 6% and 7%, but that still did not meet the limit of 2%.

### Stage 2: Leaving whole-body motion to a public model (Dec -)

The Stage 1 model could not pass the tests with disturbances, so I decided to leave whole-body motion to SONIC, a whole-body motion model released by NVIDIA. I used SONIC as is, without retraining it.

I first checked whether SONIC could walk while holding a part. Over 60 seconds of walking with no disturbance, the model trained with reinforcement learning, arms included, dropped 14.0% of the parts and SONIC dropped 0.7%. These runs started with the part already in the hand and did not account for collisions between fingers, so I use the numbers only to compare the two models. When I corrected this setup in a separate, later test, the drop rate rose sharply.

SONIC leaves the hands slightly off target, so I made up for the missing accuracy separately.

| Change                                         | What was measured                                     |  Before |   After |
| ---------------------------------------------- | ----------------------------------------------------- | ------: | ------: |
| Moved the arm further to make up the shortfall | Hand error after reaching again                       | 1.72 cm | 0.98 cm |
| Added a camera on the wrist                    | Rate of missing the part when the hand was off target |   19.4% |    6.5% |

### What I am working on now

I stopped the wrist camera work here because I am not sure the real hand can take another camera. Instead, I am testing ways to miss the part less often with other combinations of sensors. I still have to put the full sequence of picking up the part, walking and showing it back together with SONIC.

### Limitations

- I have not tested on a real robot or a real hand.
- I have not been able to compare SONIC side by side with the Stage 1 approach that passed the flat-ground test. Even that approach failed once when I measured it again under newly sampled conditions, because the hand was further from the target than the limit allows.
- The hand error figures are for when the hand backs off and then reaches in again. I could not correct the error while the hand was pressed against something, and I have not yet measured it while the robot is holding a part.
- The wrist camera results cover 24 grasps. They leave out 6 grasps where the camera hits the table.

<small>Public materials used: NVIDIA GEAR-SONIC (NVIDIA Open Model License), NVIDIA FoundationPose (inference code Apache-2.0, weights NVIDIA Open Model License), SAM 2.1 (Apache-2.0), Watch Your Step (MIT), rsl_rl (BSD-3-Clause), CMU Graphics Lab Motion Capture Database, The 100STYLE Dataset (Ian Mason, CC BY 4.0). Robot model: Unitree G1 (BSD-3-Clause). The hands and parts in the video are simple models made for this project.</small>
