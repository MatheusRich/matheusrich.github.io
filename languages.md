---
layout: skill
skill: languages
title: Languages
intro: "I fell in love with programming languages while reading <a href='https://craftinginterpreters.com/'>Crafting Interpreters</a>. Building my own language taught me more about Ruby than anything else."
redirect_from:
  - /lit/
---

## My own

<div id="lit" class="book book--ingot" style="--book: #ff8a3a; --book-dark: #c0392b; --book-band: #ffd86a">
  <h3 class="book__title">Lit</h3>
  <p class="book__note">A scripting language designed to be simple and safe. I build it for fun, with the interpreter written in Crystal. My next goal is to make Lit self-hosting: a Lit interpreter written in Lit.</p>

{% highlight lit %}
fn factorial_of { |n|
  if n <= 1 do return 1

  n * factorial_of(n - 1)
}

if let n = readln().to_i!() {
  println("The factorial of {n} is {factorial_of(n)}")
} else {
  println("Not a valid number")
}
{% endhighlight %}

  <a class="game-button" href="https://lit-lang.org/">lit-lang.org</a>
</div>

## Contributing to

<ul class="books noList">
  <li id="ruby" class="book book--blade" style="--book: #e8455e; --book-dark: #a51e3a">
    <h3 class="book__title"><a href="https://bugs.ruby-lang.org/issues/21346">Ruby</a></h3>
    <p class="book__note">Proposed <code>String#ensure_suffix</code>, which Matz approved, and fixed docs in Ruby and Prism.</p>
  </li>
  <li id="spinel" class="book book--blade" style="--book: #f08ab8; --book-dark: #b8507e">
    <h3 class="book__title"><a href="https://github.com/matz/spinel/pulls?q=is%3Apr+author%3AMatheusRich+is%3Amerged">Spinel</a></h3>
    <p class="book__why">I want to see what else Ruby can do now: fast, portable 3D games like <a href="{{ '/games/#spinelcraft' | relative_url }}">Spinelcraft</a>, and CLIs that ship as a single binary.</p>
    <p class="book__note">Compiler work on Matz's Ruby AOT compiler.</p>
  </li>
  <li id="crystal" class="book book--blade" style="--book: #bff4f8; --book-dark: #6ab8c8">
    <h3 class="book__title"><a href="https://github.com/crystal-lang/crystal/pulls?q=is%3Apr+author%3AMatheusRich+is%3Amerged">Crystal</a></h3>
    <p class="book__why">It balances a Ruby-like feel with a type system that helps me reason about code and prevents bugs. I write <a href="#lit">Lit</a> in it.</p>
  </li>
</ul>

## Talks

{% assign language_talks = site.talks | where: "topic", "languages" %}
{% include tickets.html talks=language_talks %}
