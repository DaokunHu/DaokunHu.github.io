<h2 id="publications" style="margin: 2px 0px -15px; display: flex; align-items: center;">
  Publications&emsp;&emsp;
  <div class="sort-controls ml-3" style="display: flex; gap: 12px;">
    <button class="sort-btn" data-sort="date" data-direction="desc">Date <span class="sort-arrow">↓</span></button>
    <button class="sort-btn" data-sort="cites" data-direction="desc">Cites <span class="sort-arrow">↓</span></button>
    <button class="sort-btn active" data-sort="contribution" data-direction="asc">Contribution <span class="sort-arrow">↓</span></button>
  </div>
</h2>

<div class="publications">
<ol class="bibliography" id="publication-list">

{% for link in site.data.publications.main %}
<li data-date="{{ link.date }}" data-cites="{{ link.cites | default: 0 }}" data-contribution="{{ link.contribution | default: 0 }}">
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

<style>
.sort-btn {
  padding: 4px 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  background-color: #f8f9fa;
  color: #333;
  cursor: pointer;
  font-size: 13px;
  display: flex;
  align-items: center;
  gap: 4px;
  transition: all 0.2s;
}

.sort-btn.active {
  background-color: #4a6cf7;
  color: white;
  border-color: #4a6cf7;
}

.sort-btn:hover:not(.active) {
  background-color: #e9ecef;
}

.sort-arrow {
  font-size: 10px;
}

</style>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const sortButtons = document.querySelectorAll('.sort-btn');
  const publicationList = document.getElementById('publication-list');
  const items = Array.from(publicationList.querySelectorAll('li'));
  
  // 页面加载时，按当前激活按钮的默认状态排序
  const activeBtn = document.querySelector('.sort-btn.active');
  sortPublications(activeBtn.dataset.sort, activeBtn.dataset.direction);
  
  // 监听按钮点击事件
  sortButtons.forEach(button => {
    button.addEventListener('click', function() {
      const sortField = this.dataset.sort;
      const currentDirection = this.dataset.direction; // 点击前的方向（按钮显示的方向）
      
      // 按当前方向排序（与按钮显示一致）
      sortPublications(sortField, currentDirection);
      
      // 切换方向（用于下次点击）
      const newDirection = currentDirection === 'desc' ? 'asc' : 'desc';
      this.dataset.direction = newDirection;
      
      // 更新箭头（显示下次排序的方向）
      const arrow = this.querySelector('.sort-arrow');
      arrow.textContent = newDirection === 'desc' ? '↓' : '↑';
      
      // 维护激活状态
      sortButtons.forEach(btn => btn.classList.remove('active'));
      this.classList.add('active');
    });
  });
  
  // 排序函数（保持不变）
  function sortPublications(field, direction) {
    let sortedItems;
    switch(field) {
      case 'date':
        sortedItems = items.sort((b, a) => {
          const dateA = parseInt(a.dataset.date);
          const dateB = parseInt(b.dataset.date);
          return direction === 'desc' ? dateB - dateA : dateA - dateB;
        });
        break;
      case 'cites':
        sortedItems = items.sort((b, a) => {
          const citesA = parseInt(a.dataset.cites);
          const citesB = parseInt(b.dataset.cites);
          return direction === 'desc' ? citesB - citesA : citesA - citesB;
        });
        break;
      case 'contribution':
        sortedItems = items.sort((a, b) => {
          const contA = parseFloat(a.dataset.contribution);
          const contB = parseFloat(b.dataset.contribution);
          return direction === 'desc' ? contB - contA : contA - contB;
        });
        break;
      default:
        sortedItems = items;
    }
    // 重新渲染列表
    publicationList.innerHTML = '';
    sortedItems.forEach(item => publicationList.appendChild(item));
  }
});
</script>