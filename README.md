# Robotics Data Handbook

A guide to how robots learn from experience, written for readers without a robotics background.

[Handbook](https://mikurisan.github.io/robotics-data-handbook/) · [How do robots learn to do things?](https://mikurisan.github.io/robotics-data-handbook/chapters/overview/) · [Glossary](https://mikurisan.github.io/robotics-data-handbook/glossary/) · [References](https://mikurisan.github.io/robotics-data-handbook/references/)

## Editing the handbook

- Write chapters in [docs](docs) using the [first chapter](docs/01-overview.md) as a template. Set `layout: essay`, a unique `chapter` number and a permalink such as `/chapters/<slug>/`. The [home page](index.html) lists chapters automatically.
- Use stable heading IDs so the chapter contents and saved links continue to work. Define new terms in the [glossary](glossary.md).
- Keep citations in [_data/sources.yml](_data/sources.yml). The reference index and chapter footnotes share these entries. Check chart values against the original source when editing [figures](_includes).

## Local preview

With Ruby 3.3 and Bundler installed:

```sh
bundle install
bundle exec jekyll build
ruby _checks/links.rb
bundle exec jekyll serve
```

Open <http://localhost:4000/robotics-data-handbook/>. The [Pages workflow](.github/workflows/pages.yml) checks links and publishes successful builds on `main`.
