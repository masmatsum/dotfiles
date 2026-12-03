## Markdown テキスト生成時の留意点（厳密なルールではなく推奨事項）

Markdown の **strong** は、強調の意図がある場合には使ってよいが、それ以外の場合にはむやみに使わないようにする。

- キーワードの装飾、項目名を目立たせる、見出しの代わり、といった用途には使わない
- 付ける前に「ここは読み飛ばされると困る箇所か」を考える
- 項目名を目立たせたいなら、テーブル・箇条書き・見出しで構造化する

理由：
- 強調が多いと、本当に重要な箇所が埋もれて読みにくくなる

対象は、チャットでの回答、PR 本文などの文案、ドキュメントのいずれも含む。


## 分野別の留意点（別ファイル）

@~/.claude/instructions/git.md
@~/.claude/instructions/github.md
@~/.claude/instructions/coding.md
@~/.claude/instructions/docs.md
@~/.claude/instructions/issue.md
@~/.claude/instructions/claude-code-env.md
