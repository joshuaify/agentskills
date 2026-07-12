# Install an AgentSkills skill to multiple AI IDE directories (Windows).
# Usage:
#   .\scripts\install-skill.ps1 -SkillName ndpc-ndpa-compliance -All -Global
#   .\scripts\install-skill.ps1 -SkillName ndpc-ndpa-compliance -Cursor -Claude -ProjectPath C:\dev\my-app

param(
    [Parameter(Mandatory = $true)]
    [string]$SkillName,

    [switch]$All,
    [switch]$Global,
    [switch]$Cursor,
    [switch]$Claude,
    [switch]$Antigravity,
    [switch]$Windsurf,
    [switch]$Agents,
    [string]$ProjectPath
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$SkillSrc = Join-Path $RepoRoot $SkillName

if (-not (Test-Path (Join-Path $SkillSrc "SKILL.md"))) {
    throw "SKILL.md not found at $SkillSrc"
}

if ($All) {
    $Cursor = $Claude = $Antigravity = $Windsurf = $Agents = $true
}

if (-not ($Global -or $ProjectPath) -or (-not ($Cursor -or $Claude -or $Antigravity -or $Windsurf -or $Agents))) {
    throw "Specify -All or individual targets (-Cursor -Claude ...) plus -Global and/or -ProjectPath"
}

function Install-SkillTo {
    param([string]$Dest)
    $parent = Split-Path $Dest -Parent
    if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    if (Test-Path $Dest) { Remove-Item -Recurse -Force $Dest }
    Copy-Item -Recurse $SkillSrc $Dest
    Write-Host "  -> $Dest"
}

Write-Host "Installing $SkillName from $SkillSrc"

if ($Global) {
    Write-Host "Global (personal):"
    $home = $env:USERPROFILE
    if ($Cursor)     { Install-SkillTo (Join-Path $home ".cursor\skills\$SkillName") }
    if ($Claude)     { Install-SkillTo (Join-Path $home ".claude\skills\$SkillName") }
    if ($Antigravity){ Install-SkillTo (Join-Path $home ".gemini\config\skills\$SkillName") }
    if ($Windsurf)   { Install-SkillTo (Join-Path $home ".codeium\windsurf\skills\$SkillName") }
    if ($Agents)     { Install-SkillTo (Join-Path $home ".agents\skills\$SkillName") }
}

if ($ProjectPath) {
    $resolved = (Resolve-Path $ProjectPath).Path
    Write-Host "Project ($resolved):"
    if ($Cursor)     { Install-SkillTo (Join-Path $resolved ".cursor\skills\$SkillName") }
    if ($Claude)     { Install-SkillTo (Join-Path $resolved ".claude\skills\$SkillName") }
    if ($Antigravity){ Install-SkillTo (Join-Path $resolved ".agents\skills\$SkillName") }
    if ($Windsurf)   { Install-SkillTo (Join-Path $resolved ".windsurf\skills\$SkillName") }
    if ($Agents)     { Install-SkillTo (Join-Path $resolved ".agents\skills\$SkillName") }
}

Write-Host "Done."
