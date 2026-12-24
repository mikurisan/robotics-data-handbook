{% for item in site.data.sources %}{% assign source = item[1] %}
[^{{ item[0] }}]: {{ source[page.lang] | replace: 'URL', source.url }}
{% endfor %}
