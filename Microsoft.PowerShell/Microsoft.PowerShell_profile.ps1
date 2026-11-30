echo "Load Microsoft.PowerShell_profile.ps1"

<#
Tab キー押下時の挙動を設定する（補完の挙動を変更できる）。
PowerShell のデフォルト（`TabCompleteNext`）では、入力キーにマッチするもの（候補）が複数ある状態で Tab キーを押すと、
1個めの候補を表示する（さらに Tab キーを押していくと2個めの候補、3個めの候補、と順番に表示していく）。
`Complete` にすると bash 同様の振る舞いになる
#>
Set-PSReadLineKeyHandler -Key Tab -Function Complete

# mise-en-place (mise, https://mise.jdx.dev/)
(&mise activate pwsh) | Out-String | Invoke-Expression
