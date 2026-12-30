---
layout: page
title: Claude Code 하네스
description: 기획부터 PR까지 여러 단계로 나눠 에이전트를 돌리는 개발 도구
importance: 14
category: 개인
---

| 시기 | 2026년 4월                     |
| ---- | ------------------------------ |
| 기술 | Python, Claude Code, Git hooks |

AI 코딩 에이전트에게 긴 작업을 한 번에 맡기면 맥락이 뒤섞이기 쉽습니다. 작업을 단계로 나눠 각각 따로 실행하고, 검사를 통과해야 다음 단계로 넘어가게 만든 도구들입니다.

- **[python-app-dev](https://github.com/hyeonggwon/python-app-dev)**: 파이썬 앱을 기획부터 설계, 구현, 리뷰, PR까지 진행합니다. 메인 세션은 각 단계의 결과 한 줄만 보고 다음 단계를 정합니다.
- **[python-lib-dev](https://github.com/hyeonggwon/python-lib-dev)**: 파이썬 라이브러리를 만들고 고칩니다. 리뷰 결과가 나쁘면 알맞은 앞 단계로 되돌아갑니다.
- **[harness-builder](https://github.com/hyeonggwon/harness-builder)**: 대화하면서 새로운 작업에 맞는 하네스를 만들어 주는 스킬입니다.
