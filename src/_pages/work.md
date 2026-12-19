---
layout: page
title: Work
nav_order: 1
---

<% data_work_projects.each do %>
  ![<%= it.title %> icon](<%= work_project_icon "#{it.icon}" %>){:style="width: 100px; height: 100px; border-radius: 20px"}
<% end %>
