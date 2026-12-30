---
layout: page
title: QT Coach, a Bible Meditation App
description: An app and server that answer questions that come up while meditating on the Bible. Stopped before completion
importance: 16
category: Personal
---

| Period | Aug-Oct 2025                                                       |
| ------ | ------------------------------------------------------------------ |
| Tech   | Flutter, Firebase Auth, FastAPI, PostgreSQL, SQLAlchemy, LangChain |
| Status | Unfinished. Stopped while changing the login method                |

QT is time spent reading the Bible and meditating on it. The goal of this project was to let people ask questions in the app as soon as they come up during meditation. I wrote the server code up to the question-answering feature, and stopped after building the app's login screens.

### What I built

- **App**: I built email, Google, and Kakao login screens with Flutter.
- **Questions and answers**: The server looks for supporting passages in doctrinal documents, using the same search method as the [Doctrine-Based Faith Q&A Bot](/projects/faith-counselling-bot/). It sends the answer as it is generated, then saves the question, the answer, and the supporting documents together.
- **Login tokens**: I designed the server to issue its own tokens and to replace the refresh token with a new one each time it is used. Expired tokens are deleted daily. I did not finish connecting this to Kakao login.
