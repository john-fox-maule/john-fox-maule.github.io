+++
date = '2026-12-11T19:00:26+01:00'
draft = false
title = 'Install'
description = 'Installing the prerequisites'
weight = 10
+++
- [x] [Hugo](https://gohugo.io/installation/)
- [x] [Go Programming Language](https://go.dev/doc/install)
- [x] [Node.js](https://nodejs.org/en/download)
- [x] [Dart Sass](https://sass-lang.com/dart-sass/)

### Quick install

#### Windows
```js
winget install -e --id Hugo.Hugo
winget install -e --id GoLang.Go
winget install -e --id OpenJS.NodeJS.LTS
npm install -g sass
```

#### Verify
```js
hugo version
go version
node -v
npm -v
sass --version
```