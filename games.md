---
layout: skill
skill: games
title: Game Dev
intro: "I've been playing games since forever, and recently I started to create my own. I started with games for the terminal (I even built <a href='https://github.com/MatheusRich/rich_engine'>my own engine</a>), and now I make them with <a href='https://dragonruby.org/'>DragonRuby</a>."
---

## Games I've made

<ul class="games noList">
  {%- for game in site.data.games %}
  <li id="{{ game.name | slugify }}" class="game">
    <svg class="game__box" viewBox="{{ game.x }} 18 8 12" aria-hidden="true">
      <path fill="#e8ecf6" d="M{{ game.x }} 18h8v12h-8z"/><path fill="#b8c0d8" d="M{{ game.x | plus: 7 }} 18h1v12h-1z"/>{{ game.cover }}
    </svg>
    <div>
      <h3 class="game__title"><a href="{{ game.url }}">{{ game.name }}</a></h3>
      <p class="game__note">{{ game.description }}</p>
    </div>
  </li>
  {%- endfor %}
</ul>

## Talks

{% assign game_talks = site.talks | where: "topic", "games" %}
{% include tickets.html talks=game_talks %}
