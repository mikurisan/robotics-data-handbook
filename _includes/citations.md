{% for item in site.data.sources %}
[^{{ item[0] }}]: {{ item[1].citation }}
{% endfor %}
