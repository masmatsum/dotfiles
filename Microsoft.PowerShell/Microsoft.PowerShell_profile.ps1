Write-Host "Load Microsoft.PowerShell_profile.ps1"

# ------------- Key bindings -------------

<#
Tab キー押下時の挙動を設定する（補完の挙動を変更できる）。
PowerShell のデフォルト（`TabCompleteNext`）では、入力キーにマッチするもの（候補）が複数ある状態で Tab キーを押すと、
1個めの候補を表示する（さらに Tab キーを押していくと2個めの候補、3個めの候補、と順番に表示していく）。
`Complete` にすると bash 同様の振る舞いになる
#>
Set-PSReadLineKeyHandler -Chord Tab -Function Complete

<#
Shift+Tab キー押下時の挙動を変更。
PowerShell のデフォルト（`TabCompletePrevious`）の挙動を除去する
#>
Remove-PSReadLineKeyHandler -Chord Shift+Tab

# ------------- Directories -------------

<#
参考： ホームディレクトリーの指定方法の例
- "C:/Users/$env:USERNAME"
- "$HOME"
- "$env:USERPROFILE"
#>

# 各種開発プロジェクトを格納するディレクトリー
# （※実際のフォルダー構成にしたがって記述する）
$DevProjectsRoot = "D:/Users/$env:USERNAME/DevProjects"

# ------------- Move to dir, open dirs, etc. -------------

function Open-DevTab {
    <#
    .SYNOPSIS
    ターミナルソフトで複数のタブを開く（それぞれ、所定のカレントディレクトリーを指定して開く）
    #>

    # `new-tab` の `-p` でプロファイル名を指定できる（"PowerShell" は PowerShell 7）。`-p` 未指定の場合はデフォルトのプロファイルでタブを開く
    # `new-tab` の `-d` で開始ディレクトリーを指定できる
    # （※以下はあくまでも例示。実際のプロファイルやフォルダーの構成にしたがって記述する）
    wt `
        new-tab -p "PowerShell" -d $DevProjectsRoot `
        ';' new-tab -p "Ubuntu" -d ~/DevProjects
}
Set-Alias -Name openDevTabs -Value Open-DevTab


# ------------- Dev tools etc. management -------------

# mise-en-place (mise, https://mise.jdx.dev/)
if (Get-Command mise -ErrorAction SilentlyContinue) {
    (& mise activate pwsh) | Out-String | Invoke-Expression
}

# ------------- Virtualization -------------

function Get-DockerContainerSummary {
    <#
    .SYNOPSIS
    `docker ps` の表示カラムをシンプルにしたもの

    .EXAMPLE
    Get-DockerContainerSummary -a
    # => 停止中のコンテナーも含めて表示する（引数はそのまま `docker ps` に渡される）
    #>
    docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{truncate .Ports 25}}\t{{.Image}}" @args
}
Set-Alias -Name dockerPsSimple -Value Get-DockerContainerSummary
<#
参考：
docker の `--format` オプションで指定可能なフィールドは、以下を参照
https://docs.docker.com/reference/cli/docker/container/ls/#format

Format command については、以下を参照
[Format command and log output | Docker Docs]
https://docs.docker.com/engine/cli/formatting/
#>

# ------------- Version control (Git) -------------

function Add-GitWorktree {
    <#
    .SYNOPSIS
    `git worktree add <path> ...` をラップしたコマンド

    .DESCRIPTION
    引数として suffix を指定すると、カレントディレクトリー（Gitリポジトリー）と同じ階層に、元ディレクトリと同じ prefix を持つワークツリーを作成する

    .PARAMETER Suffix
    元のディレクトリー名の末尾に付ける文字列

    .PARAMETER RemainingArgs
    `git worktree add` にそのまま渡す残りの引数

    .EXAMPLE
    cd repo-a
    Add-GitWorktree __2 feature/a
    # => `git worktree add ../repo-a__2 feature/a` が実行される
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Suffix,

        [Parameter(ValueFromRemainingArguments)]
        [string[]]$RemainingArgs
    )

    $repoRoot = git rev-parse --show-toplevel
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Not a git repository."
        return
    }

    $repoName = Split-Path $repoRoot -Leaf
    $worktreePath = Join-Path (Split-Path $repoRoot -Parent) ($repoName + $Suffix)

    git worktree add $worktreePath @RemainingArgs
}
Set-Alias -Name gitWorktreeAdd -Value Add-GitWorktree
