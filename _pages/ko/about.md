---
layout: about
title: 소개
permalink: /ko/
subtitle: Physical AI · 임베디드 AI 엔지니어 · 델타엑스

profile:
  align: right
  image: HyeongGwon-Kim.jpg
  image_circular: false

selected_papers: false
social: true

announcements:
  enabled: false

latest_posts:
  enabled: false
---

델타엑스에서 임베디드 AI 엔지니어로 일하고 있으며, 중점 분야는 로보틱스와 AI입니다. 휴머노이드 로봇이 물건을 집고, 들고, 옮기게 만드는 일을 시뮬레이션에서 하고 있습니다. 차량 실내 카메라로 운전자 부주의를 감지하는 소프트웨어의 설계와 검증도 맡고 있습니다.

그전에는 AI 서버와 차량용 소프트웨어를 만들었습니다. 차량용 소프트웨어 회사인 오비고에서는 자연어 요청을 받아 브라우저를 대신 조작하는 AI 에이전트의 서버와, 오디오에서 광고를 넣기 좋은 지점을 찾는 서버를 설계했습니다. 양산차용 브라우저의 유지보수와 신기능 개발을 하고, 르노 양산차에 들어간 게임 앱도 만들었습니다. 자동차용 밸브를 만드는 유니크에서는 차량용 GPS 펌웨어와 밸브 평가 시스템을 만들었습니다.

2020년에 숭실대학교 컴퓨터학부를 졸업했습니다.

<div style="clear: both"></div>

## 델타엑스에서 하는 것

2026년부터 하고 있는 일입니다. 휴머노이드 로봇이 상자를 옮기고, 부품을 쥔 채 걷고, 밀리거나 넘어져도 회복하게 만듭니다. 실제 로봇에 올리기 전 단계로, 로봇 일은 모두 시뮬레이션에서 했습니다.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign featured = site.projects | where: "lang", page.lang | where: "featured", true | sort: "importance" %}
    {% assign robots = featured | where: "category", "로봇" %}
    {% for project in robots %}
      {% include projects.liquid %}
    {% endfor %}
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "델타엑스" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

## 오비고에서 만든 것

2024년 2월부터 2026년까지 한 일입니다.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "오비고" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

## 유니크에서 만든 것

2022년 6월부터 2024년 2월까지 한 일입니다.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "유니크" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

혼자 만든 것과 학교·교육 과정에서 만든 것까지 모두 보려면 [모든 프로젝트](/ko/projects/)로 가세요.
