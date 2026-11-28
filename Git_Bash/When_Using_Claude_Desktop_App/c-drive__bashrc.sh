echo "Load /c/Users/$USERNAME/.bashrc"

# このファイルは、Claude Desktop App (for Windows) の Claude Code の Bash から読まれる
# （Git Bash を自分の手で起動したときには読まれない）

# mise (https://mise.jdx.dev/)
eval "$(mise activate bash)"

# ...その他、Claude Code の Bash に必要な設定があれば書く...
