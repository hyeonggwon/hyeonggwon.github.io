---
layout: page
title: AI Browser Agent Server
description: An agent server that takes natural language requests and operates the browser for the user
importance: 1
category: Work
company: Obigo
---

| Period  | Oct 2025 - Mar 2026                                                |
| ------- | ------------------------------------------------------------------ |
| Company | Obigo (for its own browser)                                        |
| Role    | Python server design (API, task state management, load evaluation) |
| Tech    | Python, FastAPI, LangGraph, LangChain, Locust, Docker              |

This is the server for a feature that operates the browser automatically when the user asks in natural language. The server takes the request, breaks it into predefined tasks and makes an execution plan, and the browser follows that plan.

Operating a browser takes several steps, and along the way the network can drop or exceptions can occur. I paid particular attention to keeping the server from losing track of how far a task has gotten.

### What I did

- **Breaking requests into tasks**: I described the available tasks in a fixed JSON format and stored them as vectors. When a request comes in, the server finds the tasks that match its intent and passes them to the LLM along with the request (RAG).
- **Model serving**: I self-hosted open-source models. To use limited GPUs efficiently, I designed asynchronous processing and a multi-worker structure.
- **Task state management**: I used a LangGraph state machine to implement the state transitions of a task from start to finish, including exceptions.
- **Communication that survives disconnects**: Normally the connection stays open and the server pushes task status updates. I designed it so that when the network drops, it falls back to repeatedly asking the server for the status (polling) and the task in progress continues.
- **Load testing**: I built a load testing system with Locust and produced the performance figures needed to decide between on-premises and cloud.
