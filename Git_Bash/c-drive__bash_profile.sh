echo "Load /c/Users/$USERNAME/.bash_profile"

# このファイルは、Git Bash を自分の手で起動したときに読まれる、起点となるファイル

# ホームディレクトリを D ドライブに変更
export HOME="/d/Users/$USERNAME"

if [ -f ~/.bash_profile ]; then
  source ~/.bash_profile
fi
