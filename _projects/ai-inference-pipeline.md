---
layout: page
title: AI Ad Server
description: A multi-stage inference server that listens to audio and finds good points to insert ads
importance: 2
category: Work
company: Obigo
---

| Period  | Aug-Oct 2025                                                      |
| ------- | ----------------------------------------------------------------- |
| Company | Obigo (for its own web app)                                       |
| Role    | Python server design (API, DB, pipeline)                          |
| Tech    | Python, FastAPI, PostgreSQL, SQLAlchemy, Alembic, Whisper, Docker |

This project started as a way to use AI to reduce inefficiency in the existing ad system. The server analyzes audio content, finds good points to insert ads (cue points), and produces a VMAP document that says when to play them.

At first there was no set method for finding cue points. I proposed using pauses in speech as candidates and choosing among them by the surrounding context, and I designed the whole pipeline that way.

### Processing steps

1. Download the MP3, turn the speech into text with Whisper, and find the stretches with no speech.
2. Analyze the text for changes of speaker and topic, and for context.
3. For each stretch with no speech, add up scores for the reasons an ad would and would not fit there. If the total passes the threshold, it becomes a cue point.
4. Save the results to the DB and create a VMAP that places the next ad based on when the previous one played.

The steps are connected asynchronously. I designed and implemented the API and DB schema with FastAPI, PostgreSQL and Alembic.

### Result

I combined existing models instead of training a new one. In human evaluation of the cue points it found, accuracy was 80%.
