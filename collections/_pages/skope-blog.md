---
title: Blog Skope
subtitle: Comunicados y Análisis del Observatorio
description: Últimas noticias, comunicados y análisis breves del observatorio económico Skope.
image: '/images/skope-blog-header.jpg'
permalink: /skope/blog/
content_blocks:
  - _bookshop_name: page-heading
    title: Blog Skope
    description: Comunicados y análisis breves del observatorio económico
  - _bookshop_name: posts-list
    show_posts: true
    filter_category: "skope-blog"
  - _bookshop_name: newsletter
    newsletter_title: Newsletter Skope
    newsletter_description: Recibe los últimos análisis y comunicados del observatorio económico
    newsletter_identifier: skope-newsletter
    newsletter_button: Suscribirse
---

<div class="container">
  <div class="page animate">
    <h1>Tipos de Contenido</h1>

    <h2>Suscripción a Actualizaciones</h2>

    <p>Para recibir notificaciones sobre nuevos análisis y comunicados del observatorio, suscríbete a nuestro newsletter.</p>

    {% bookshop
      newsletter newsletter_title="Newsletter Skope"
      newsletter_description="Recibe los últimos análisis y comunicados del observatorio económico"
      newsletter_identifier="skope-newsletter"
      newsletter_button="Suscribirse"
    %}

    <hr />

    <h2>Archivo por Fecha</h2>

    <div class="archive-navigation">
      {% assign posts_by_year = skope_blog_posts | group_by_exp: "post", "post.date | date: '%Y'" %}
      {% for year in posts_by_year %}
      <div class="year-section">
        <h3>{{ year.name }}</h3>
        {% assign posts_by_month = year.items | group_by_exp: "post", "post.date | date: '%B'" %}
        {% for month in posts_by_month %}
        <div class="month-section">
          <h4>{{ month.name }} ({{ month.items | size }})</h4>
          <ul class="posts-list">
            {% for post in month.items %}
            <li>
              <span class="post-date">{{ post.date | date: "%d" }}</span>
              <a href="{{ post.url }}">{{ post.title }}</a>
            </li>
            {% endfor %}
          </ul>
        </div>
        {% endfor %}
      </div>
      {% endfor %}
    </div>

    <hr />

    <p><em>El blog de Skope es actualizado regularmente con base en el calendario de publicación de estadísticas oficiales y eventos económicos relevantes.</em></p>
  </div>
</div>
