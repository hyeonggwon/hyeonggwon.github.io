---
layout: page
title: G1-loco-manipulation-nav
description: A humanoid robot picks a box off a shelf, walks to the bin it is told to use, and puts the box in. The project joins walking, navigation and picking into one task
img: assets/img/projects/stack-card.jpg
og_image: /assets/img/projects/stack-card.jpg
importance: 1
category: Robotics
featured: true
---

| Period  | Sep-Nov 2026                                                                                                                                                                                                   |
| ------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Company | DeltaX                                                                                                                                                                                                         |
| Robot   | Unitree G1 (simulation)                                                                                                                                                                                        |
| Role    | Decided the overall architecture and stages, directed the implementation, drove the robot to build the map, observed failure cases, decided the retraining direction and final model, set the success criteria |
| Tech    | Isaac Sim, ROS 2, Nav2, GR00T fine-tuning, LiDAR localization, MQTT (VDA5050), Docker                                                                                                                          |

G1 is a humanoid robot about 130 cm tall. I made it pick a box off a shelf, walk to the bin it is told to use, and put the box in, as one continuous task from start to finish. This is the stage before moving to a real robot, and all testing was done in a simulated warehouse.

{% include video.liquid path="assets/video/g1-mission-stack.mp4" class="img-fluid rounded z-depth-1" controls=true muted=true loop=true title="Simulation of G1 picking up a box and carrying it to a bin" caption="The final test of 10 box moves, condensed to 30 seconds. Left: the warehouse from above. Right: the robot's head camera. The flat blue objects on the tables are the bins." %}

### Why I started

For a humanoid to carry things, walking, picking and placing have to run together without a break. NVIDIA had released an AI model for G1 that could do this, but it had only learned to use a single bin on the right. Starting from that model, I set the goal of moving the box to whichever of several bins the robot is told to use.

### Stage 1: One AI model does everything (Sep)

This model takes camera images and an instruction in words and directly outputs the robot's motion. Models like this are called VLAs (vision-language-action models). I retrained it so that it could also use bins on the left and behind. For training demonstrations, one recording of a person controlling the robot was varied in the simulator to make 100 for each bin position.

{% include video.liquid path="assets/video/bin-left-compare-en.mp4" class="img-fluid rounded z-depth-1" controls=true muted=true loop=true title="Placing into the left bin: public model vs. retrained model" caption="The robot is told to use the bin on the left. The public model walks off the opposite way with the box. The retrained model turns left and lowers the box into the bin. This is the earlier model, trained on scenes with only one bin." %}

When I retrained it on scenes with all three bins visible, only the "left" instruction failed, and it failed all 16 times. The left-turn speed was being clipped at less than a third of the speed in the demonstrations. The cause was a setting carried over unchanged from the public model, which only used the right bin. After the setting was fixed and the bin layout and box placement were changed as well, the final evaluation ran 16 trials per instruction. It succeeded 16 times for right, 10 for left and 16 for behind. Counting only boxes placed properly on the bin floor, and not those resting on the bin wall, the numbers are 12, 6 and 10.

The limits of giving everything to one model also showed. I ran 48 trials on the model trained with single-bin scenes, using mismatched instructions such as "put it in the right bin" when the bin was on the left. It never refused a mismatched instruction. In other words, it moves without checking whether the bin is really there.

The public model used in Stage 1 (GR00T N1.6) is licensed only for research and evaluation, so the Stage 1 results were used only for experiments. Stage 2 uses N1.7, whose license also allows commercial use.

### Stage 2: Splitting the roles (Oct-Nov)

So I had the mission decide which bin to go to, and had the robot walk there using a map. The AI model handled only picking and placing.

| Part           | What it does                                              | What I used                                |
| -------------- | --------------------------------------------------------- | ------------------------------------------ |
| Mission        | Gives instructions in order: where to go and what to do   | NVIDIA Mission Control                     |
| Navigation     | Knows its position on the map and finds a path            | Nav2, LiDAR localization                   |
| Pick and place | Moves the arms and hands while looking through the camera | NVIDIA GR00T N1.7, retrained for this task |
| Walking        | Moves the legs without falling                            | AGILE, a public walking model              |

These parts were made separately and do not connect out of the box. To join them, I designed two parts and directed their implementation: a program that links the simulator to the robot software, and a task server that hands over to picking on arrival and starts the robot walking again once the pick is done.

{% include figure.liquid path="assets/img/projects/g1-stack-en.png" class="img-fluid rounded z-depth-1" alt="Architecture: the cloud mission goes through the mission client, splits into navigation and the task server, and passes through whole-body control to G1" caption="Overall architecture. Blue boxes are the parts built or modified in this project." zoomable=true %}

### Problems I solved while connecting the parts

**The robot lost its position when it walked.** To reach a bin, it has to know where it is on the map, but a humanoid's body sways with every step. The map built from camera images was off by 60 cm, so I switched to LiDAR, which measures distances to the surroundings with a laser. A sensor correction turned on in this project's configuration also turned out not to suit this LiDAR, so it was turned off. After that, I ran a 31-segment walking test twice and the robot completed it both times. The median position error was 1.6 to 1.7 cm and the maximum was 27.7 cm.

**The robot reached the bin and then stood still for 60 seconds.** This happened in 17 of 53 placing attempts. A check of the 359 demonstrations used to teach the model showed that in every one the robot stood still for the first second. I took this to mean the model had learned to copy the standing as well, so I had only that one second cut and the model retrained. In the 12 placing attempts after that, it never stalled.

**The robot reported arrival while it was still walking.** The reports came 19 to 40 seconds early. The cause was a bug in the publicly released program that receives missions: it did not clear the ID of the previous command. After a one-line fix, the robot reported within 1 second of arriving.

### Result

I ran 10 trials of moving a box from the shelf to whichever of five bins the robot was told to use. Each move allows up to three attempts, and on a retry the robot and the box go back to their starting positions. The simulator judged success.

|             | First connected (Oct 24) | Final (Nov 3) |
| ----------- | -----------------------: | ------------: |
| Boxes moved |                     3/10 |      **9/10** |

In the final test, 7 of the moves succeeded on the first attempt, and the robot never fell.

### Limitations

- I did not run this on a real robot.
- The warehouse and the bin positions are fixed, and there is no obstacle avoidance.
- Deciding when to stop picking and whether placing was finished relied on ground truth from the simulator.
- A feature that checks whether the bin is really there and refuses if it is not was only designed. I avoided the Stage 1 problem by having the robot walk to preset bin positions.
- I ran each of the two tests only once, and changed several things together between them.

<small>Public components used: NVIDIA Isaac Sim, Isaac Lab-Arena, Isaac Lab Mimic, Isaac ROS, GR00T N1.6 (non-commercial license) and N1.7, HOMIE v2 walking policy (Stage 1; the OpenHomie project is CC BY-NC 4.0), AGILE walking policy, Nav2, GLIM (MIT), lidar_localization_ros2 (BSD-2-Clause, partly modified), [Arena-G1-Loco-Manipulation-Task](https://huggingface.co/datasets/nvidia/Arena-G1-Loco-Manipulation-Task) (NVIDIA, CC BY 4.0, new demonstrations generated by varying the originals). Robot model: Unitree G1. The warehouse in the videos is rendered from NVIDIA Isaac Sim and Isaac Lab-Arena assets.</small>
