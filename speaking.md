---
layout: skill
skill: speaking
intro: "I started giving talks at local meetups, and now I speak at conferences like Tropical on Rails and RailsConf (the last one!). I avoid bullet points to keep my slides dynamic and engaging. I also run <a href='https://rubydf.com/'>Ruby DF</a>, the Ruby meetup in Brasília."
title: Speaking
redirect_from:
  - /talking
  - /talks
---

{% include tickets.html talks=site.talks heading="h2" %}

<script>
  // ▶ Play shows the talk on the stage's screen. Without JavaScript it is a
  // plain link to the video.
  (() => {
    const scene = document.querySelector('.scene');
    const svg = scene.querySelector('svg');
    let player;

    const place = () => {
      const box = svg.getBoundingClientRect(), ctm = svg.getScreenCTM(), sceneBox = scene.getBoundingClientRect();
      const corner = (x, y) => new DOMPoint(x, y).matrixTransform(ctm);
      const from = corner(37, 12), to = corner(123, 60);
      Object.assign(player.style, {
        left: `${from.x - sceneBox.left}px`, top: `${from.y - sceneBox.top}px`,
        width: `${to.x - from.x}px`, height: `${to.y - from.y}px`
      });
    };

    const stop = () => {
      player?.remove();
      player = null;
      scene.classList.remove('playing');
    };

    document.querySelectorAll('.talk__play').forEach((link) => link.addEventListener('click', (event) => {
      event.preventDefault();
      stop();
      const src = link.dataset.embed + (link.dataset.embed.includes('?') ? '&' : '?') + 'autoplay=1';
      player = document.createElement('div');
      player.className = 'stage-video';
      player.innerHTML = `<iframe src="${src}" title="${link.closest('li').querySelector('.ticket__title').textContent}" allow="autoplay; encrypted-media; picture-in-picture" allowfullscreen></iframe>` +
        '<button class="stage-video__close" type="button" aria-label="Stop the talk">✕</button>';
      player.querySelector('button').addEventListener('click', () => {
        stop();
        link.focus();
      });
      scene.append(player);
      scene.classList.add('playing');
      place();
      scene.scrollIntoView({ block: 'start' });
      player.querySelector('button').focus({ preventScroll: true });
    }));

    addEventListener('resize', () => player && place());
  })();
</script>
