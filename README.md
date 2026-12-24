# 具身数据手册

面向没有机器人专业背景的读者，从日常动作出发，介绍具身数据的来源、用途与局限。

**[手册首页](https://mikurisan.github.io/robotics-data-handbook/)** · [第一篇：机器人如何学会做事？](https://mikurisan.github.io/robotics-data-handbook/chapters/overview/) · [术语表](https://mikurisan.github.io/robotics-data-handbook/glossary/) · [资料索引](https://mikurisan.github.io/robotics-data-handbook/references/)

## 编辑与核对

- [首页](index.html) 按 `chapter` 排序，自动列出所有使用 `layout: essay` 的文章。新文章放入 [docs](docs)，参照[首篇](docs/01-overview.md)填写元数据，并从首页的规划列表中移除对应选题。
- [术语表](glossary.md) 用日常例子解释文中概念。[来源数据](_data/sources.yml) 供文章脚注和[资料索引](references.html)共用。
- [_includes](_includes) 存放轨迹、采集方式和实验图。实验图的条长由原始分数计算，修改数据时请同时核对图注和引用。
- [_layouts/essay.html](_layouts/essay.html) 根据带有英文锚点的二级标题生成目录。样式和原创 SVG 位于 [assets](assets)。

## 本地预览

使用 Ruby 3.3 和 Bundler，在仓库根目录执行：

```sh
bundle install
bundle exec jekyll serve
```

访问 <http://localhost:4000/robotics-data-handbook/>。推送至 `main` 后，由仓库的 [Pages 工作流](.github/workflows/pages.yml) 构建并发布。
