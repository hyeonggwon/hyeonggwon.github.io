---
layout: page
title: Doctrine-Based Faith Q&A Bot
description: A RAG chatbot that bases its answers on passages it finds in doctrinal documents and the Bible
importance: 15
category: Personal
---

| Period | Sep 2025 - Feb 2026                                                                           |
| ------ | --------------------------------------------------------------------------------------------- |
| Tech   | Python, LangChain, FAISS, bge-m3, bge-reranker-v2-m3, Gemma 3 27B                             |
| Code   | [hyeonggwon/faith-counselling-ai-bot](https://github.com/hyeonggwon/faith-counselling-ai-bot) |

This chatbot lets people ask even small questions about faith without feeling awkward. General LLMs learn from the writings of many religions together, so when asked about the doctrine of a particular denomination, they can easily give answers that sound right but are wrong. So I had the bot find relevant passages in Presbyterian doctrinal documents (the Westminster Confession of Faith, the Westminster Larger and Shorter Catechisms, and the Heidelberg Catechism) and the Bible (Korean Revised Version), and base its answers on them.

### How it builds an answer

1. Documents are split into chunks of 1,000 characters, converted to vectors, and stored in FAISS. I chose bge-m3 as the embedding model after looking at Korean retrieval benchmarks.
2. When a question comes in, the bot finds documents with a similar meaning.
3. A reranking model checks again how relevant they are to the question, and only the 3 best matches go to the LLM.
4. The answer appears as the LLM writes it, so users do not have to wait for it to finish.

I used the same search method in [QT Coach, a Bible Meditation App](/projects/qt-coach/).
