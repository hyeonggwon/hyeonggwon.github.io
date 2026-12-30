---
layout: page
title: 풍력 발전량 하루 전 예측
description: 날씨 예보 세 개를 합쳐 내일의 시간별 발전량을 예측
img: assets/img/projects/wind-card.png
og_image: /assets/img/projects/wind-two-weeks.png
importance: 12
category: 개인
---

| 시기 | 2026년 12월                              |
| ---- | ---------------------------------------- |
| 기술 | Python, scikit-learn, pandas, matplotlib |

제주 한경풍력(21MW)의 내일 0~24시 발전량을 시간별로 예측했습니다. 예보 하나를 쓰는 것보다 여러 개를 합치는 것이 나은지 확인하는 것이 목표였습니다.

### 결과

2025년 4월부터 1년(8,742시간)을 시험 구간으로 썼습니다. 오차는 설비용량 대비 평균 절대 오차입니다.

| 방법                     |      오차 |
| ------------------------ | --------: |
| 월·시각별 평균           |    10.54% |
| IFS 예보                 |     6.59% |
| ICON 예보                |     6.03% |
| GFS 예보                 |     5.92% |
| 세 예보를 한 모델에 넣기 |     5.67% |
| **세 예측의 단순 평균**  | **5.56%** |

{% include figure.liquid path="assets/img/projects/wind-two-weeks.png" class="img-fluid rounded z-depth-1" alt="2026년 1월 2주 동안의 예측 범위와 실제 발전량" caption="시험 구간 중 2주. 파란 띠가 10~90% 예측 범위, 검은 선이 실제 발전량입니다." zoomable=true %}

### 결과를 읽을 때 주의할 점

- 시험 기간에 발전기 몇 대가 거의 멈춰 있어서, 오차가 작게 나온 데는 발전량 자체가 줄어든 영향이 큽니다.
- 10~90% 예측 범위에 실제 값이 96.5% 들어왔습니다. 목표인 80%보다 범위가 너무 넓습니다.
- 표는 매달 최신 실적으로 다시 학습한 결과입니다. 실적은 1년에 한 번만 공개되므로, 한 번 학습해 1년 동안 쓰면 단순 평균의 오차는 5.84%입니다. 이때도 예보 하나만 쓰는 것보다 작습니다.
- 가짜 예보와 가짜 실적으로 시험해, 예측 시점 뒤에 나온 예보나 실적이 쓰이지 않는 것을 확인했습니다.

{% include figure.liquid path="assets/img/projects/wind-monthly-error.png" class="img-fluid rounded z-depth-1" alt="월별 평균 절대 오차와 실제 최대 출력" caption="월별 오차(위)와 그 달의 실제 최대 출력(아래). '합침'은 세 예보를 한 모델에 넣은 방법입니다." zoomable=true %}

<small>발전 실적: 한국남부발전(공공데이터포털). 날씨 예보: [Open-Meteo.com](https://open-meteo.com/) (CC BY 4.0), 원본은 NOAA GFS, DWD ICON, ECMWF IFS이며 보간·가공했습니다. 발전소 좌표: © OpenStreetMap contributors (ODbL).</small>
