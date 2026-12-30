---
layout: page
title: push-and-fall-recovery
description: A reinforcement learning project that taught one humanoid to stay standing when pushed and another to get up after a fall
img: assets/img/projects/push-test.jpg
og_image: /assets/img/projects/push-test.jpg
importance: 3
category: Robotics
featured: true
---

| Period  | Aug 2026                                                                                                                    |
| ------- | --------------------------------------------------------------------------------------------------------------------------- |
| Company | DeltaX                                                                                                                      |
| Robot   | ROBOTIS K1, Unitree G1 (simulation)                                                                                         |
| Role    | Chose the tasks and robots, directed the implementation, decided to start from public models, decided when to stop training |
| Tech    | MuJoCo, reinforcement learning (PPO), PyTorch, JAX                                                                          |

Robots that walk on two legs fall when they are pushed or lose their footing. If a person has to stand them up every time, it is hard to leave them to work alone. So I taught two different robots one skill each: staying up when pushed (push recovery) and getting up without help after a fall (fall recovery). I used reinforcement learning, where the robot learns by repeated trial and error in a simulator.

{% include figure.liquid path="assets/img/projects/push-test.jpg" class="img-fluid rounded z-depth-1" alt="G1 being pushed in the direction of a yellow arrow in the simulator" caption="Pushing G1 by hand in the simulator. It has been pushed in the direction of the yellow arrow and one foot is off the ground. This is not a scene from the test counted below." zoomable=true %}

### Getting up after a fall (K1)

K1 is a humanoid robot with 23 joints that weighs 34.8 kg. The starting point was public code that teaches a different robot, T1, to get up, adapted for K1.

Ported as is, it ran into a problem during training. The code has a rule that ends the episode when the joints put out too much power, and the cutoff was set for T1. Measuring in simulation how much power K1 needs to get up showed that the rule was stopping even proper get-ups, every one of them. The cutoff was reset for K1, and the penalty for moving the joints fast was lowered.

{% include figure.liquid path="assets/img/projects/k1-power-en.png" class="img-fluid rounded z-depth-1" alt="Peak power in successful get-ups is 4.4 to 8 kW with a median of 6.3 kW. The original cutoff goes from 3 to 0.7 kW, and the new cutoff from 9 to 5 kW" caption="Peak power K1 used to get up, and the cutoffs that end an episode. The original cutoff was below what successful get-ups used, so all of them were stopped." zoomable=true %}

As a result, K1 got up all 64 times it was dropped in arbitrary poses. The median time to stand was 1.8 seconds.

### Staying up when pushed (G1)

I took a public G1 walking model and continued training it while it was pushed from the side. In a test of 20 pushes at 100 N for 0.2 seconds each, the number it withstood rose from 16 to 20. When I continued training with stronger pushes (up to 300 N), the number dropped to 10, so I stopped there.

### Limitations

- I did not run this on a real robot.
- Getting up and staying up were done separately on different robots, and I did not manage to join them into one.
- I tested push recovery with only 20 pushes per model, too few to say for certain that it improved. No model withstood 200 N or more.
- The power needed to get up is a value calculated in simulation. I did not check whether a real K1 can deliver that much.

<small>Public materials used: mjlab_playground (Apache-2.0), unitree_rl_mjlab (Apache-2.0), ROBOTIS ai_sapiens (Apache-2.0), MuJoCo Playground (Apache-2.0). Robot models: ROBOTIS K1, Unitree G1.</small>
