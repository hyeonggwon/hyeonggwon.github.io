---
layout: page
title: Claude Code Harness
description: Development tools that run agents in separate stages, from planning to PR
importance: 14
category: Personal
---

| Period | Apr 2026                       |
| ------ | ------------------------------ |
| Tech   | Python, Claude Code, Git hooks |

When an AI coding agent gets a long task all at once, its context easily gets mixed up. These tools split the work into stages, run each one separately, and move to the next stage only after the checks pass.

- **[python-app-dev](https://github.com/hyeonggwon/python-app-dev)**: Takes a Python app from planning through design, implementation and review to a PR. The main session sees only a one-line result from each stage and decides the next stage from that.
- **[python-lib-dev](https://github.com/hyeonggwon/python-lib-dev)**: Builds and modifies Python libraries. If the review result is bad, it goes back to the appropriate earlier stage.
- **[harness-builder](https://github.com/hyeonggwon/harness-builder)**: A skill that builds a harness for a new kind of task through conversation.
