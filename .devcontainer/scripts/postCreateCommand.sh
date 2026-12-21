npm install --save-exact --save-dev sass-embedded@1.109.0
npm pkg set scripts.hugo=hugo
hugo mod npm pack
npm install