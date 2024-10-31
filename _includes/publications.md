<h2 id="publications" style="margin: 2px 0px -15px;">Publications</h2>

<div class="publications">
<ol class="bibliography">

{% for link in site.data.publications.main %}

<li>
<div class="pub-row">
  <div class="col-sm-3 abbr" style="position: relative;padding-right: 15px;padding-left: 15px;">
    {% if link.image %} 
    <img src="{{ link.image }}" class="teaser img-fluid z-depth-1" style="width=100px;height=40%">
    {% endif %}
    {% if link.conference_short %} 
    <abbr class="badge">{{ link.conference_short }}</abbr>
    {% endif %}
  </div>
  <div class="col-sm-9" style="position: relative;padding-right: 15px;padding-left: 20px;">
      <div class="title"><a href="{{ link.detail }}">{{ link.title }}</a>
      {% if link.cites %}
      <a href='{{site.google_scholar}}'><img src="https://img.shields.io/badge/{{link.cites}}-blue?logo=Google%20Scholar&labelColor=f6f6f6&color=9cf&style=flat&label=citations"></a>
      {% endif %}
      {% if link.source_code %}
      <a href="https://github.com/{{link.source_code}}"><img src="https://img.shields.io/github/stars/{{link.source_code}}?style=flat&logo=github" alt=""></a>      
      {% endif %}
      </div>
      <div class="author">
      {% for author in link.authors%}
        {%if forloop.first%}
        {%else%}
        ,&nbsp;
        {%endif%}
        {% assign found=false %}
	{% assign owner=false%}
        {% for wb in site.data.publications.website%}
          {% for wbb in wb %}
            {% if wbb contains author %}
              {% assign name=wbb[0] %}
              {% assign web=wbb[1] %}
              {% assign found=true %}
            {% endif %}
          {% endfor %}
        {% endfor %}
        {% for ows in site.data.publications.owner%}
          {% for ow in ows %}
            {% if ow contains author %}
              {% assign owner=true %}
            {% endif %}
          {% endfor %}
        {% endfor %}
        {% if found == true %}
          <a href="{{web}}">{{name}}</a><i class="fas fa-external-link-alt" style="font-size:0.5rem"></i>
        {% elsif owner==true %}
	  <b>{{author}}</b>
        {%else%}
          {{author}}
        {% endif %}
      {% endfor %}
      </div>
      <div class="periodical"><em>{{ link.conference }}</em>
      </div>
    <div class="links">
      {% if link.pdf %} 
      <a href="{{ link.pdf }}" class="btn btn-sm z-depth-0" role="button" target="_blank" style="font-size:12px;">PDF</a>
      {% endif %}
      {% if link.code %} 
      <a href="{{ link.code }}" class="btn btn-sm z-depth-0" role="button" target="_blank" style="font-size:12px;">Code</a>
      {% endif %}
      {% if link.page %} 
      <a href="{{ link.page }}" class="btn btn-sm z-depth-0" role="button" target="_blank" style="font-size:12px;">Project Page</a>
      {% endif %}
      {% if link.bibtex %} 
      <a href="{{ link.bibtex }}" class="btn btn-sm z-depth-0" role="button" target="_blank" style="font-size:12px;">BibTex</a>
      {% endif %}
      {% if link.notes %} 
      <strong> <i style="color:#e74d3c">{{ link.notes }}</i></strong>
      {% endif %}
      {% if link.others %} 
      {{ link.others }}
      {% endif %}
    </div>
  </div>
</div>
</li>

<br>

{% endfor %}

</ol>
</div>

