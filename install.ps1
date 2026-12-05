# Installs the App Factory skills, agents, tools, and project templates.
#
#   .\install.ps1                                       install Antigravity skills globally (%USERPROFILE%\.gemini\config\skills)
#   .\install.ps1 -Project <dir>                        install into <dir>\.agents\skills (default Target: Antigravity)
#   .\install.ps1 -Project <dir> -Target All            install for both Antigravity (.agents) and Claude Code (.claude)
#   .\install.ps1 -Templates <dir>                      also copy Project Brain templates, hooks, and scripts into <dir>
#                                                       (creates <dir> if needed; never overwrites existing project files)
#
# Re-run after editing the kit: existing copies of App Factory skills and agents are replaced,
# while unrelated skills (e.g., ponytail, tdd) are left untouched.
param(
  [string]$Project,
  [string]$Templates,
  [ValidateSet('Antigravity', 'Claude', 'All')]
  [string]$Target = 'Antigravity'
)
$ErrorActionPreference = 'Stop'
$kit = $PSScriptRoot
$projectRoot = if ($Project) {
  if (-not (Test-Path $Project)) { New-Item -ItemType Directory -Force $Project | Out-Null }
  (Resolve-Path $Project).Path
} else {
  $null
}

function Copy-KitSkills([string]$SkillsDest) {
  New-Item -ItemType Directory -Force $SkillsDest | Out-Null
  Get-ChildItem (Join-Path $kit 'skills') -Directory | ForEach-Object {
    $targetDir = Join-Path $SkillsDest $_.Name
    if (Test-Path $targetDir) { Remove-Item $targetDir -Recurse -Force }
    Copy-Item $_.FullName $targetDir -Recurse
    "skill  [$SkillsDest] $($_.Name)"
  }
}

if ($Target -eq 'Antigravity' -or $Target -eq 'All') {
  $agySkills = if ($projectRoot) { Join-Path $projectRoot '.agents\skills' } else { Join-Path $env:USERPROFILE '.gemini\config\skills' }
  Copy-KitSkills $agySkills
}

if ($Target -eq 'Claude' -or $Target -eq 'All') {
  $claudeBase = if ($projectRoot) { Join-Path $projectRoot '.claude' } else { Join-Path $env:USERPROFILE '.claude' }
  $claudeSkills = Join-Path $claudeBase 'skills'
  $claudeAgents = Join-Path $claudeBase 'agents'
  Copy-KitSkills $claudeSkills
  New-Item -ItemType Directory -Force $claudeAgents | Out-Null
  Get-ChildItem (Join-Path $kit 'agents') -Filter *.md | ForEach-Object {
    Copy-Item $_.FullName (Join-Path $claudeAgents $_.Name) -Force
    "agent  [$claudeAgents] $($_.BaseName)"
  }
}

if ($Templates) {
  if (-not (Test-Path $Templates)) { New-Item -ItemType Directory -Force $Templates | Out-Null }
  $dest = (Resolve-Path $Templates).Path
  $src = Join-Path $kit 'skills\af-project-brain\assets\templates'
  Get-ChildItem $src -Recurse -File -Force | ForEach-Object {
    $rel = $_.FullName.Substring($src.Length + 1)
    # Template entry files carry *.template.md in the kit so agents don't load them as live rules here.
    $rel = $rel -replace '^CLAUDE\.template\.md$', 'CLAUDE.md'
    $rel = $rel -replace '^AGENTS\.template\.md$', 'AGENTS.md'
    $to = Join-Path $dest $rel
    if (Test-Path $to) {
      "kept   $rel (already there)"
    } else {
      New-Item -ItemType Directory -Force (Split-Path $to -Parent) | Out-Null
      Copy-Item $_.FullName $to
      "new    $rel"
    }
  }

  # Copy design-render and project-brain-board helpers into scripts/ alongside check-private.js.
  @('design-render.js', 'project-brain-board.js') | ForEach-Object {
    $toolSrc = Join-Path $kit "tools\$_"
    $toolDest = Join-Path $dest "scripts\$_"
    if (Test-Path $toolSrc) {
      if (Test-Path $toolDest) {
        "kept   scripts\$_ (already there)"
      } else {
        New-Item -ItemType Directory -Force (Split-Path $toolDest -Parent) | Out-Null
        Copy-Item $toolSrc $toolDest
        "new    scripts\$_"
      }
    }
  }

  # Ensure standard Project Brain directories exist from day one.
  @(
    'docs\legal',
    'docs\research',
    'docs\reviews',
    'docs\store',
    'docs\ops',
    'docs\marketing',
    'docs\screenshots',
    'docs\design-package'
  ) | ForEach-Object {
    $dir = Join-Path $dest $_
    if (-not (Test-Path $dir)) {
      New-Item -ItemType Directory -Force $dir | Out-Null
      "dir    $_"
    }
  }
}

"installed target=$Target"
