---
layout: page
title: Play
nav_order: 2
---

<ul>
  <% projects = collections.personal_projects.sort_by{it.data.title} %>
  <% projects.each do %>
    <li>
      <%= link_to it.data.title, it.data.project_url %>
    </li>
  <% end %>
</ul>
