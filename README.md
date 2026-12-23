# 具身数据手册

面向没有机器人专业背景的读者，从日常动作出发，介绍具身数据的来源、用途与局限。

**[在线阅读第一篇：机器人如何学会做事？——具身数据的发展现状](https://mikurisan.github.io/robotics-data-handbook/)**

## 编辑与核对

- [正文](index.md) 使用 Markdown。数据与实验结论附原始来源，统计口径和测试条件随图文说明。
- [_includes](_includes) 存放轨迹、采集方式和实验图。实验图的条长由原始分数计算，修改数据时请同时核对图注和引用。
- [_layouts/essay.html](_layouts/essay.html) 根据带有英文锚点的二级标题生成目录。样式和原创 SVG 位于 [assets](assets)。

## 本地预览

使用 Ruby 3.3 和 Bundler，在仓库根目录执行：

```sh
bundle install
bundle exec jekyll serve
```

访问 <http://localhost:4000/robotics-data-handbook/>。推送至 `main` 后，由仓库的 [Pages 工作流](.github/workflows/pages.yml) 构建并发布。
