---
layout: page
title: push-and-fall-recovery
description: 한 휴머노이드에게는 밀려도 버티는 법을, 다른 휴머노이드에게는 넘어진 뒤 일어나는 법을 강화학습으로 가르친 프로젝트
img: assets/img/projects/push-test.jpg
og_image: /assets/img/projects/push-test.jpg
importance: 3
category: 로봇
featured: true
---

| 시기 | 2026년 8월                                                                    |
| ---- | ----------------------------------------------------------------------------- |
| 소속 | 델타엑스                                                                      |
| 로봇 | ROBOTIS K1, Unitree G1 (시뮬레이션)                                           |
| 역할 | 과제와 로봇 선정, 구현 지시, 공개 모델에서 시작하는 방향 결정, 학습 중단 결정 |
| 기술 | MuJoCo, 강화학습(PPO), PyTorch, JAX                                           |

두 발로 걷는 로봇은 밀리거나 발을 헛디디면 넘어집니다. 그때마다 사람이 세워 줘야 한다면 혼자 일을 맡기기 어렵습니다. 그래서 밀려도 버티는 것(push recovery)과 넘어진 뒤 스스로 일어나는 것(fall recovery)을 서로 다른 두 로봇에게 각각 가르쳤습니다. 시뮬레이터에서 시행착오를 되풀이하며 배우게 하는 강화학습을 썼습니다.

{% include figure.liquid path="assets/img/projects/push-test.jpg" class="img-fluid rounded z-depth-1" alt="시뮬레이터에서 노란 화살표 방향으로 밀리는 G1" caption="시뮬레이터에서 G1을 직접 밀어 보는 화면. 노란 화살표 방향으로 밀려 한 발이 들린 순간입니다. 아래 횟수를 잰 시험의 장면은 아닙니다." zoomable=true %}

### 넘어지면 일어나기 (K1)

K1은 관절이 23개, 무게가 34.8kg인 사람 모양 로봇입니다. T1이라는 다른 로봇에게 일어나는 법을 가르치는 공개 코드를 K1에 맞게 옮기는 것에서 시작했습니다.

그대로 옮기니 학습 도중에 문제가 생겼습니다. 이 코드에는 관절이 너무 큰 출력을 내면 그 판을 끝내는 규칙이 있는데, 기준이 T1에 맞춰져 있었습니다. K1이 일어나는 데 필요한 출력을 시뮬레이션에서 재 보니, 제대로 일어나는 동작까지 이 규칙이 모두 끊고 있었습니다. 기준을 K1에 맞게 다시 정하고, 관절을 빨리 움직일 때 주는 벌점도 낮췄습니다.

{% include figure.liquid path="assets/img/projects/k1-power.png" class="img-fluid rounded z-depth-1" alt="성공한 기립의 최대 출력은 4.4~8kW이고 중앙값은 6.3kW. 기존 종료 기준은 3에서 0.7kW, 다시 정한 기준은 9에서 5kW" caption="K1이 일어날 때 쓴 최대 출력과 판을 끝내는 기준. 원래 기준은 성공한 동작보다 낮아서 모두 끊겼습니다." zoomable=true %}

그 결과 아무 자세로나 64번 떨어뜨려도 모두 일어났고, 서기까지 걸린 시간은 중앙값 1.8초였습니다.

### 밀려도 버티기 (G1)

공개된 G1 걷기 모델을 옆에서 미는 상황에서 이어 학습시켰습니다. 100N의 힘으로 0.2초씩 20번 밀었을 때, 버틴 횟수가 16번에서 20번으로 늘었습니다. 더 센 힘(300N까지)으로 이어서 학습시키자 오히려 10번으로 줄어, 거기서 멈췄습니다.

### 한계

- 실제 로봇에서는 돌리지 않았습니다.
- 일어나기와 버티기는 서로 다른 로봇에서 따로 했고, 하나로 잇지 못했습니다.
- 버티기는 20번씩만 시험해, 나아졌다고 확실히 말하기에는 적습니다. 200N 이상은 어떤 모델도 버티지 못했습니다.
- 일어나는 데 필요한 출력은 시뮬레이션에서 계산한 값이고, 실제 K1이 그만큼 낼 수 있는지는 확인하지 않았습니다.

<small>사용한 공개 자료: mjlab_playground(Apache-2.0), unitree_rl_mjlab(Apache-2.0), ROBOTIS ai_sapiens(Apache-2.0), MuJoCo Playground(Apache-2.0). 로봇 모델: ROBOTIS K1, Unitree G1.</small>
