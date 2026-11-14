# exma23.github.io

Personal knowledge index built with [jekyll-theme-yat](https://github.com/jeffreytse/jekyll-theme-yat), deployed to GitHub Pages via GitHub Actions on every push to `master`.

## Vietnamese & LaTeX math support

- **Vietnamese**: UTF-8 with the *Be Vietnam Pro* webfont (full diacritics: ạ ả ầ ậ ế ộ ơ ư đ …), falling back to Noto Sans. Just write Vietnamese in any post.
- **Math**: [MathJax 3](https://www.mathjax.org/) is loaded on every page (`mathjax: true` in `_config.yml`; set `mathjax: false` in a post's front matter to disable). All of these work:
  - Inline: `$x^2$` or `\(x^2\)`
  - Display: `$$ \int_0^\infty e^{-x} dx $$` or `\[ \int_0^\infty e^{-x} dx \]`

  Because kramdown (GFM) eats the backslash in `\(`, `\)` `\[`, `\]`, a small pre-render plugin (`_plugins/math-delimiters.rb`) protects those delimiters — code blocks and inline code are untouched. You can write LaTeX-style delimiters normally.
- `lang: vi` can be set in a post's front matter for correct Vietnamese typography/hyphenation on that page.

## Local development

Ruby/Jekyll runs from the conda env `jekyll` (created once with
`conda create -n jekyll -c conda-forge 'ruby=3.3' gcc_linux-64 gxx_linux-64`):

```sh
# activate the env (or add ~/miniconda3/envs/jekyll/bin to PATH)
conda activate jekyll

bundle install        # first time only
bundle exec jekyll serve --drafts   # preview at http://127.0.0.1:4000
```

`_drafts/2026-11-01-render-test.md` contains a Vietnamese + math test page you can use to check rendering (drafts are only published with `--drafts`, never on the live site).

## Deploy

Push to `master` — GitHub Actions (`.github/workflows/build-jekyll.yml`) builds and deploys to `gh-pages`.
