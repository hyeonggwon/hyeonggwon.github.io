---
layout: about
title: About
permalink: /
subtitle: Physical AI · Embedded AI Engineer · DeltaX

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

I am an embedded AI engineer at DeltaX, and my main focus is robotics and AI. I am working on getting humanoid robots to pick up, hold and carry objects, currently in simulation. I also design and verify software that detects driver inattention with an in-cabin camera.

Before that, I worked on AI servers and automotive software. At Obigo, an automotive software company, I designed the server for an AI agent that operates the browser from natural language requests, and another that finds good points in audio to insert ads. I also maintained a browser for production cars and added new features to it, and developed a game app installed in Renault production cars. At UNICK, which makes automotive valves, I built automotive GPS firmware and a valve test system.

I received my bachelor's degree from the School of Computer Science and Engineering at Soongsil University in 2020.

<div style="clear: both"></div>

## At DeltaX

My work since 2026. I get humanoid robots to carry boxes, walk while holding a part, and recover when they are pushed or fall. This is the stage before moving to real robots, and all of the robot work was done in simulation.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign featured = site.projects | where: "lang", page.lang | where: "featured", true | sort: "importance" %}
    {% assign robots = featured | where: "category", "Robotics" %}
    {% for project in robots %}
      {% include projects.liquid %}
    {% endfor %}
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "DeltaX" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

## At Obigo

My work from February 2024 to 2026.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "Obigo" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

## At UNICK

My work from June 2022 to February 2024.

<div class="projects">
  <div class="row row-cols-1 row-cols-md-3">
    {% assign work = site.projects | where: "lang", page.lang | where: "company", "UNICK" | sort: "importance" %}
    {% for project in work %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
</div>

To see everything, including what I built on my own and in school and training courses, go to [all projects](/projects/).
