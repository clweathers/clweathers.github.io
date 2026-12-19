---
layout: page
title: Posts
nav_order: 3
---

<ul>
  <% collections.posts.each do %>
    <li>
      <%= it.data.date.strftime("%Y-%m-%d") %> - <%= link_to it.data.title, it.relative_url %>
    </li>
  <% end %>
</ul>
