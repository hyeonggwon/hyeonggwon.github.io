---
layout: page
title: Running Robot Experiments with Five AI Agents
description: A way of working with role-based agents and approval gates, so I can trust the experiment numbers even when I work alone
importance: 5
category: Robotics
featured: true
---

| Period  | Dec 2026 - (in progress)                                         |
| ------- | ---------------------------------------------------------------- |
| Company | DeltaX                                                           |
| Role    | Design of the goals, rules and approval gates, and all decisions |
| Tech    | Claude, Orca, git, pytest, CSV experiment registry               |

I built this system so that I could handle research, hypotheses, implementation, experiments and review at the same time on my own and still trust the numbers. I decide what to do, what to trust and when to stop.

### How it works

- **Separate roles**: The lead, paper-watch, strategy, experiment and review agents each write only to their assigned places.
- **Human approval gates**: Final topic choices, experiment designs, claims, submissions, GPU use, installs and large downloads go ahead only after I approve them.
- **Criteria first**: Pass criteria are written down before a run and are not changed after the results are in. Failed experiments are not deleted either.
- **Testing the tests**: The review agent plants bugs in the code on purpose to see whether the tests catch them. In one implementation, the tests caught none of the 4 bugs planted in the pass/fail code, so the tests were fixed first.

### So far

In one month, 146 runs were registered and 124 of them finished, and 82 decisions were recorded. These counts include short checks and repeats that changed only the random seed.

I am using this system to look for a new method, but so far I have neither a method nor a paper. Since December 10, I have looked at 54 candidates for a new method, and none survived to the end. In one case, I [tested a method without knowing it had already been published](/projects/vla-latency/).
