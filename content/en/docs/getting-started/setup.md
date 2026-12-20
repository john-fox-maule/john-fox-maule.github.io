+++
date = '2026-12-11T19:38:01+01:00'
draft = false
title = 'Setup'
description = 'Initialize GitHub repository. Initialize hugo, and test it.'
weight = 15
+++
### GitHub repository
Create a repository named \<user\>.github.io containing a README [Creating a GitHub Pages site](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site)

### Initialize
Clone the repository and initialize it.
```js
git clone git@github.com:<user>/<user>.github.io.git
hugo new site <user>.github.io --force
cd <user>.github.io
hugo mod init github.com/<user>/<user>.github.io
hugo mod get github.com/docsy/docsy/theme@v0.18.1
```

### Configure hugo.toml

Modfy baseURL
```js
baseURL = 'https://<user>.github.io/'
```

Then append below
```js
contentDir = 'content/en'
defaultContentLanguage =  'en'
defaultContentLanguageInSubdir = false

[caches]
  [caches.images]
    dir = ':cacheDir/images'

[languages]
  [languages.en]
    label ="English"
    weight = 1
    
[markup.goldmark.parser.attribute]
  block = true

[markup.goldmark.renderer]
  unsafe = true

[markup.highlight]
  style = "tango"

[menus]
  [[menus.main]]
    name = "About"
    pageRef = "/about"
    weight = 10
  [[menus.main]]
    name = "Documentation"
    pageRef = "/docs"
    weight = 20

[module]
  proxy = "direct"
  # uncomment line below for temporary local development of module
  # replacements = "github.com/docsy/docsy/theme -> ../../docsy/theme"
  [module.hugoVersion]
    extended = true
    min = "0.160.1"
  [[module.imports]]
    path = "github.com/docsy/docsy/theme"
    disable = false
```

Merges Node.js dependencies from all Hugo modules into a “packages/hugoautogen” npm workspace.
```js
npm install --save-exact --save-dev sass-embedded@1.109.0
npm pkg set scripts.hugo=hugo
hugo mod npm pack
npm install
```

### Test
Preview the site at [http://localhost:1313](http://localhost:1313)

### Add .gitignore
Add the .gitignore and then stage and commit the files.

```js
# Hugo-generated assets
.hugo_build.lock
/packages/hugoautogen/hugo_packagemeta.json
/public
/resources

# npm assets
node_modules/

# Apps & services
/.vscode

# Lychee link-check cache: derived from link-cache.jsonc by lychee-norm-cache
.lycheecache
```
