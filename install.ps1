$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$configDir = "$HOME\.config\opencode"

Write-Host "Installing opencode skills..." -ForegroundColor Cyan

# Create directories if not exist
$skillsDir = "$configDir\skills"
$commandsDir = "$configDir\command"
if (-not (Test-Path $skillsDir)) { New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null }
if (-not (Test-Path $commandsDir)) { New-Item -ItemType Directory -Path $commandsDir -Force | Out-Null }

# Copy skills
$srcSkills = "$scriptDir\skills"
if (Test-Path $srcSkills) {
    Get-ChildItem $srcSkills -Directory | ForEach-Object {
        $skillName = $_.Name
        $dest = "$skillsDir\$skillName"
        if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
        Copy-Item $_.FullName $dest -Recurse -Force
        Write-Host "  Installed skill: $skillName" -ForegroundColor Green
    }
}

# Copy commands
$srcCommands = "$scriptDir\commands"
if (Test-Path $srcCommands) {
    Get-ChildItem $srcCommands -Filter "*.md" | ForEach-Object {
        $dest = "$commandsDir\$($_.Name)"
        Copy-Item $_.FullName $dest -Force
        Write-Host "  Installed command: $($_.Name)" -ForegroundColor Green
    }
}

Write-Host "`nDone! Restart opencode to activate." -ForegroundColor Cyan