# 一键推送到 GitHub（Windows / PowerShell 5.1+）
# 用法：
#   $env:GITHUB_TOKEN = "ghp_xxx"      # 只需一次
#   .\push.ps1 -Repo "你的用户名/adult-tension-local"
# 可选：-Private 建私有仓库；-Token 直接传；-Branch 换分支名。

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$Repo,          # owner/name
    [string]$Token = $env:GITHUB_TOKEN,
    [string]$Branch = "main",
    [switch]$Private
)

$ErrorActionPreference = "Stop"

if (-not $Token) {
    throw "没有 token。先设置 `$env:GITHUB_TOKEN，或在 GitHub → Settings → Developer settings → Personal access tokens 生成一个带 repo 权限的 token。"
}

$owner = ($Repo -split '/')[0]
$name  = ($Repo -split '/')[-1]
if (-not $owner -or -not $name) { throw "Repo 要写成 用户名/仓库名" }

$headers = @{
    Authorization          = "token $Token"
    "User-Agent"           = "adult-tension-local"
    Accept                 = "application/vnd.github+json"
}

# 1. 仓库不存在就建一个
$repoExists = $false
try {
    Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo" -Headers $headers -Method Get | Out-Null
    $repoExists = $true
} catch {
    if ($_.Exception.Response.StatusCode.value__ -ne 404) { throw }
}

if (-not $repoExists) {
    $body = @{
        name        = $name
        description = "纯文件存档的成人中文互动小说技能（18+），无脚本依赖，DSH 桌面/安卓通用"
        private     = [bool]$Private
    } | ConvertTo-Json
    Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Headers $headers -Method Post -Body $body -ContentType "application/json" | Out-Null
    Write-Host "已创建仓库 $Repo"
}

# 2. 本地提交
if (-not (Test-Path ".git")) { git init -b $Branch | Out-Null }
git add -A
git -c user.name="adult-tension-local" -c user.email="adult-tension-local@users.noreply.github.com" `
    commit -m "feat: 本地存档的成人互动小说技能" --quiet
if ($LASTEXITCODE -ne 0) { Write-Host "没有新改动，直接推送" }

# 3. 推送（token 只出现在这一次命令里，不写进 .git/config）
$url = "https://x-access-token:$Token@github.com/$Repo.git"
git -c http.sslBackend=openssl push $url "HEAD:$Branch"
if ($LASTEXITCODE -ne 0) { throw "推送失败，检查 token 权限与仓库名" }

Write-Host "完成：https://github.com/$Repo"
