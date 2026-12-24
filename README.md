# Robotics Data Handbook · 具身数据手册

A bilingual guide to how robots learn from experience, written for readers without a robotics background.

从日常动作出发，向没有机器人专业背景的读者介绍具身数据的来源、用途与局限。

| English | 简体中文 |
| --- | --- |
| [Handbook](https://mikurisan.github.io/robotics-data-handbook/en/) | [手册首页](https://mikurisan.github.io/robotics-data-handbook/zh/) |
| [How do robots learn to do things?](https://mikurisan.github.io/robotics-data-handbook/en/chapters/overview/) | [机器人如何学会做事？](https://mikurisan.github.io/robotics-data-handbook/chapters/overview/) |
| [Glossary](https://mikurisan.github.io/robotics-data-handbook/en/glossary/) | [术语表](https://mikurisan.github.io/robotics-data-handbook/glossary/) |
| [References](https://mikurisan.github.io/robotics-data-handbook/en/references/) | [资料索引](https://mikurisan.github.io/robotics-data-handbook/references/) |

The root page defaults to English and remembers an explicit language choice in the browser. Language-specific URLs always open as requested. Existing Chinese article and guide links are unchanged.

## Maintaining both editions · 双语维护

- Publish both versions together. Pair [English](docs/en/01-overview.md) and [Chinese](docs/01-overview.md) chapters using `layout: essay`, `lang: en` or `lang: zh-CN`, and matching `chapter`, `updated`, heading IDs and footnote IDs. Use `/en/chapters/<slug>/` and `/chapters/<slug>/`. The home pages list chapters automatically.
- Edit shared labels, chart captions and planned topics in [_data/i18n](_data/i18n). Keep the numerical results in [_includes/scores.html](_includes/scores.html). Store each reference URL once in [_data/sources.yml](_data/sources.yml); both the reference index and footnotes use it.
- 同一篇文章的中英文版本一起维护，保留相同的章节编号、更新日期、标题锚点和脚注标识。同步更新[英文术语表](en/glossary.md)和[中文术语表](glossary.md)。图表数值、来源链接只维护一份，标题、图注和资料说明分别翻译。
- CI checks page pairs, interface keys, dates, anchors and figure structure before deployment. Review the actual wording and figures in both languages as part of each edit. 自动检查不能替代译文与事实核对。

## Local preview · 本地预览

Ruby 3.3 + Bundler:

```sh
bundle install
bundle exec jekyll build
ruby _checks/bilingual.rb
bundle exec jekyll serve
```

Open <http://localhost:4000/robotics-data-handbook/>. The [Pages workflow](.github/workflows/pages.yml) deploys successful builds on `main`.
