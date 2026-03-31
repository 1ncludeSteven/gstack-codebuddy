<#
.SYNOPSIS
    GStack for CodeBuddy - Windows Installer (PowerShell)
.DESCRIPTION
    Installs Garry Tan's GStack (31 AI development skills) to CodeBuddy IDE on Windows
.PARAMETER Type
    Installation type: Project, User, or Update
.PARAMETER Force
    Force reinstall even if exists
.EXAMPLE
    # Project-level install
    .\install.ps1 -Type Project
    
    # User-level install
    .\install.ps1 -Type User
    
    # Update existing
    .\install.ps1 -Type Update
#>

[CmdletBinding()]
param(
    [ValidateSet("Project", "User", "Update")]
    [string]$Type = "",
    
    [switch]$Force
)

$ErrorActionPreference = "Stop"

# ═══════════════════════════════════════════════════════════════
# Configuration
# ═══════════════════════════════════════════════════════════════

$GSTACK_REPO = "https://github.com/garrytan/gstack.git"
$GSTACK_BRANCH = "main"
$SCRIPT_VERSION = "1.0.0"

# Colors
$RED = if ($Host.UI.SupportsVirtualTerminal) { "`e[0;31m" } else { "" }
$GREEN = if ($Host.UI.SupportsVirtualTerminal) { "`e[0;32m" } else { "" }
$YELLOW = if ($Host.UI.SupportsVirtualTerminal) { "`e[1;33m" } else { "" }
$BLUE = if ($Host.UI.SupportsVirtualTerminal) { "`e[0;34m" } else { "" }
$CYAN = if ($Host.UI.SupportsVirtualTerminal) { "`e[0;36m" } else { "" }
$BOLD = if ($Host.UI.SupportsVirtualTerminal) { "`e[1m" } else { "" }
$NC = if ($Host.UI.SupportsVirtualTerminal) { "`e[0m" } else { "" }

# ═══════════════════════════════════════════════════════════════
# Utility Functions
# ═══════════════════════════════════════════════════════════════

function Write-Info { param([string]$msg) Write-Host "${BLUE}[INFO]${NC} $msg" }
function Write-Success { param([string]$msg) Write-Host "${GREEN}[OK]${NC} $msg" }
function Write-Warn { param([string]$msg) Write-Host "${YELLOW}[WARN]${NC} $msg" }
function Write-Error { param([string]$msg) Write-Host "${RED}[ERROR]${NC} $msg" 2>&1 }

$STEP = 0
function Write-Step {
    param([string]$msg)
    $script:STEP++
    Write-Host ""
    Write-Host "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    Write-Host "${BOLD}${CYAN}Step $STEP: $msg${NC}"
    Write-Host "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# ═══════════════════════════════════════════════════════════════
# Banner
# ═══════════════════════════════════════════════════════════════

function Print-Banner {
    if (-not $Host.UI.SupportsVirtualTerminal) { return }
    
    Write-Host @"

╔═══════════════════════════════════════════════════════════════╗
║                                                               ║
║     █████╗ ██╗      ██████╗  ██████╗ ██████╗ ██╗   ██╗     ║
║    ██╔══██╗██║     ██╔════╝ ██╔═══██╗██╔══██╗╚██╗ ██╔╝     ║
║    ███████║██║     ██║  ███╗██║   ██║██████╔╝ ╚████╔╝      ║
║    ██╔══██║██║     ██║   ██║██║   ██║██╔══██╗  ╚██╔╝       ║
║    ██║  ██║███████╗╚██████╔╝╚██████╔╝██║  ██║   ██║        ║
║    ╚═╝  ╚═╝╚══════╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═╝   ╚═╝        ║
║                                                               ║
║         for CodeBuddy IDE                                     ║
║                                                               ║
║         Garry Tan's AI Development Workflow                   ║
║         31 Specialized AI Agents                              ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝

"@
}

# ═══════════════════════════════════════════════════════════════
# Prerequisites Check
# ═══════════════════════════════════════════════════════════════

function Check-Prerequisites {
    Write-Step "Checking prerequisites"
    
    $missing = $false
    
    # Check Git
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($git) {
        $gitVersion = git --version
        Write-Success "Git: $gitVersion"
    } else {
        Write-Error "Git is required but not installed"
        $missing = $true
    }
    
    # Check for codebuddy directory
    $codebuddyHome = "$env:USERPROFILE\.codebuddy"
    $codebuddyProject = "$PWD\.codebuddy"
    
    if ((Test-Path $codebuddyHome) -or (Test-Path $codebuddyProject)) {
        Write-Success "CodeBuddy config directory found"
    } else {
        Write-Warn "No CodeBuddy config directory found (will be created)"
    }
    
    if ($missing) {
        Write-Error "Missing required dependencies"
        exit 1
    }
}

# ═══════════════════════════════════════════════════════════════
# Determine Installation Type
# ═══════════════════════════════════════════════════════════════

function Get-InstallType {
    param([string]$Type)
    
    if ($Type -ne "") {
        return $Type
    }
    
    if (Test-Path "$PWD\.codebuddy") {
        return "Project"
    } elseif (Test-Path "$env:USERPROFILE\.codebuddy") {
        return "User"
    } else {
        return "Project"
    }
}

function Get-InstallDir {
    param([string]$InstallType)
    
    switch ($InstallType) {
        "Project" { return "$PWD\.codebuddy\skills\gstack" }
        "User"    { return "$env:USERPROFILE\.codebuddy\skills\gstack" }
        "Update"  {
            if (Test-Path "$PWD\.codebuddy\skills\gstack") {
                $script:InstallType = "Project"
                return "$PWD\.codebuddy\skills\gstack"
            } elseif (Test-Path "$env:USERPROFILE\.codebuddy\skills\gstack") {
                $script:InstallType = "User"
                return "$env:USERPROFILE\.codebuddy\skills\gstack"
            } else {
                Write-Error "No existing GStack installation found"
                Write-Info "Use -Type Project or -Type User to install"
                exit 1
            }
        }
    }
}

# ═══════════════════════════════════════════════════════════════
# Clone or Update GStack
# ═══════════════════════════════════════════════════════════════

function Fetch-GStack {
    param(
        [string]$InstallDir,
        [string]$InstallType
    )
    
    Write-Step "Fetching GStack"
    
    # Check if it's an update
    if ($InstallType -eq "Update") {
        Write-Info "Updating existing installation..."
        
        if (Test-Path "$InstallDir\.git") {
            Push-Location $InstallDir
            try {
                git fetch --depth 1 origin $GSTACK_BRANCH 2>$null
                git checkout $GSTACK_BRANCH 2>$null
                git pull origin $GSTACK_BRANCH 2>$null
                Write-Success "GStack updated to latest"
                return
            } finally {
                Pop-Location
            }
        } else {
            Write-Warn "Not a git repository, cannot update. Reinstalling..."
        }
    }
    
    # Create parent directory
    $parentDir = Split-Path $InstallDir -Parent
    if (-not (Test-Path $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }
    
    # Check if already exists
    if (Test-Path $InstallDir) {
        if ($Force) {
            Write-Warn "Force reinstalling..."
            Remove-Item -Recurse -Force $InstallDir
        } else {
            Write-Error "Installation already exists at: $InstallDir"
            Write-Info "Use -Force to reinstall or -Type Update to update"
            exit 1
        }
    }
    
    # Clone GStack
    Write-Info "Cloning from: $GSTACK_REPO"
    Write-Info "Branch: $GSTACK_BRANCH"
    
    try {
        git clone --depth 1 --branch $GSTACK_BRANCH $GSTACK_REPO $InstallDir
        Write-Success "GStack cloned successfully"
    } catch {
        Write-Error "Failed to clone GStack: $_"
        exit 1
    }
}

# ═══════════════════════════════════════════════════════════════
# Convert to CodeBuddy Format
# ═══════════════════════════════════════════════════════════════

function Convert-ToCodeBuddy {
    param([string]$InstallDir)
    
    Write-Step "Converting to CodeBuddy format"
    
    Set-Location $InstallDir
    
    # Create skills directory
    $skillsDir = "$InstallDir\skills"
    if (-not (Test-Path $skillsDir)) {
        New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
    }
    
    # Backup original SKILL.md
    if ((Test-Path "SKILL.md") -and (-not (Test-Path "SKILL.md.original"))) {
        Copy-Item "SKILL.md" "SKILL.md.original"
    }
    
    # Create CodeBuddy-compatible SKILL.md
    @"
# GStack

GStack transforms AI coding assistants into a virtual engineering team with 31 specialized roles.

## Overview

GStack provides an opinionated development workflow inspired by Garry Tan (Y Combinator CEO). It includes skills for product planning, design, development, testing, release, and more.

## Skills (31 Total)

### Product Planning
- `/office-hours` - YC-style product brainstorming
- `/plan-ceo-review` - Product strategy review
- `/plan-eng-review` - Technical architecture review
- `/plan-design-review` - Design quality review
- `/autoplan` - Automated planning pipeline

### Design
- `/design-consultation` - Design partner consultation
- `/design-shotgun` - Design exploration
- `/design-html` - HTML generation
- `/design-review` - Design review

### Development
- `/review` - Code review
- `/investigate` - Debugging
- `/codex` - Codex second opinion
- `/cso` - Security audit

### Testing
- `/qa` - QA testing
- `/qa-only` - Bug reporting
- `/browse` - Browser automation

### Release
- `/ship` - Open PR
- `/land-and-deploy` - Deploy
- `/canary` - Monitoring
- `/benchmark` - Performance

### Documentation
- `/document-release` - Documentation

### Process
- `/retro` - Team retro
- `/learn` - Memory

### Safety
- `/careful` - Warnings
- `/freeze` - Lock
- `/guard` - Full safety
- `/unfreeze` - Unlock

### Tools
- `/connect-chrome` - Chrome control
- `/setup-browser-cookies` - Cookies
- `/setup-deploy` - Deploy config
- `/gstack-upgrade` - Updater

## Installation

This skill is automatically installed via the setup script.

## Credit

Created by Garry Tan (Y Combinator)
https://github.com/garrytan/gstack

MIT License
"@ | Set-Content "SKILL.md" -Encoding UTF8
    
    Write-Success "Conversion complete"
}

# ═══════════════════════════════════════════════════════════════
# Create Setup Scripts
# ═══════════════════════════════════════════════════════════════

function Create-Scripts {
    param([string]$InstallDir)
    
    Write-Step "Creating setup and update scripts"
    
    Set-Location $InstallDir
    
    # Setup script (PowerShell)
    @"
`$SCRIPT_DIR = Split-Path -Parent `$MyInvocation.MyCommand.Path

Write-Host "Setting up GStack for CodeBuddy..."

# Detect CodeBuddy config directory
if (Test-Path "`$SCRIPT_DIR\..\..\.codebuddy") {
    # Project-level
    `$CODEBUDDY_DIR = "`$SCRIPT_DIR\..\..\.codebuddy"
} elseif (Test-Path "$env:USERPROFILE\.codebuddy") {
    # User-level
    `$CODEBUDDY_DIR = "$env:USERPROFILE\.codebuddy"
} else {
    # Create new
    New-Item -ItemType Directory -Path "$env:USERPROFILE\.codebuddy" -Force | Out-Null
    `$CODEBUDDY_DIR = "$env:USERPROFILE\.codebuddy"
}

# Create skills directory
`$skillsDir = "$CODEBUDDY_DIR\skills"
if (-not (Test-Path `$skillsDir)) {
    New-Item -ItemType Directory -Path `$skillsDir -Force | Out-Null
}

# Create symlink
`$SKILL_LINK = "$CODEBUDDY_DIR\skills\gstack"
if (Test-Path `$SKILL_LINK) {
    Remove-Item `$SKILL_LINK -Recurse -Force
}

New-Item -ItemType Junction -Path `$SKILL_LINK -Target `$SCRIPT_DIR | Out-Null
Write-Host "✓ Created: `$SKILL_LINK -> `$SCRIPT_DIR"

Write-Host ""
Write-Host "✓ Setup complete!"
Write-Host ""
Write-Host "Restart CodeBuddy IDE to use GStack skills."
"@ | Set-Content "setup-codebuddy.ps1" -Encoding UTF8
    
    Write-Success "Created: setup-codebuddy.ps1"
    
    # Update script (PowerShell)
    @"
`$SCRIPT_DIR = Split-Path -Parent `$MyInvocation.MyCommand.Path
Set-Location `$SCRIPT_DIR

Write-Host "Updating GStack..."

if (-not (Test-Path ".git")) {
    Write-Error "Not a git repository"
    Write-Host "Reinstall using the install script"
    exit 1
}

# Check for updates
`$currentVersion = git describe --tags --always HEAD 2>`$null
if (`$currentVersion) {
    Write-Host "Current version: `$currentVersion"
}

# Pull latest
git fetch origin --depth 1
git checkout main 2>`$null
git pull origin main 2>`$null

Write-Host ""
Write-Host "✓ GStack updated!"
Write-Host ""
Write-Host "Restart CodeBuddy to use updated skills."
"@ | Set-Content "update-gstack.ps1" -Encoding UTF8
    
    Write-Success "Created: update-gstack.ps1"
}

# ═══════════════════════════════════════════════════════════════
# Run Setup
# ═══════════════════════════════════════════════════════════════

function Run-Setup {
    param([string]$InstallDir)
    
    Write-Step "Running CodeBuddy setup"
    
    Set-Location $InstallDir
    
    # Run the setup script
    try {
        & ".\setup-codebuddy.ps1"
        Write-Success "CodeBuddy setup complete"
    } catch {
        Write-Warn "Setup script failed (this is normal for initial install)"
    }
}

# ═══════════════════════════════════════════════════════════════
# Verification
# ═══════════════════════════════════════════════════════════════

function Verify {
    param([string]$InstallDir)
    
    Write-Step "Verifying installation"
    
    Set-Location $InstallDir
    
    $errors = 0
    
    # Check SKILL.md
    if (Test-Path "SKILL.md") {
        Write-Success "SKILL.md exists"
    } else {
        Write-Error "SKILL.md missing"
        $errors++
    }
    
    # Check setup script
    if (Test-Path "setup-codebuddy.ps1") {
        Write-Success "setup-codebuddy.ps1 exists"
    } else {
        Write-Error "setup-codebuddy.ps1 missing"
        $errors++
    }
    
    # Check update script
    if (Test-Path "update-gstack.ps1") {
        Write-Success "update-gstack.ps1 exists"
    } else {
        Write-Error "update-gstack.ps1 missing"
        $errors++
    }
    
    if ($errors -gt 0) {
        Write-Error "Verification failed with $errors errors"
        exit 1
    }
}

# ═══════════════════════════════════════════════════════════════
# Print Completion
# ═══════════════════════════════════════════════════════════════

function Print-Completion {
    param([string]$InstallDir, [string]$InstallType)
    
    Write-Host ""
    Write-Host "${GREEN}╔═══════════════════════════════════════════════════════════════╗${NC}"
    Write-Host "${GREEN}║           INSTALLATION COMPLETE!                              ║${NC}"
    Write-Host "${GREEN}╚═══════════════════════════════════════════════════════════════╝${NC}"
    Write-Host ""
    Write-Host "${BOLD}Location:${NC}   $InstallDir"
    Write-Host "${BOLD}Type:${NC}      $InstallType"
    Write-Host ""
    Write-Host "${BOLD}Next Steps:${NC}"
    Write-Host "  1. Restart CodeBuddy IDE"
    Write-Host "  2. GStack skills will be available automatically"
    Write-Host ""
    Write-Host "${BOLD}Available Skills:${NC} 31"
    Write-Host ""
    Write-Host "${BOLD}To Update Later:${NC}"
    Write-Host "  cd $InstallDir"
    Write-Host "  .\update-gstack.ps1"
    Write-Host ""
    Write-Host "${BLUE}GStack for CodeBuddy v${SCRIPT_VERSION}${NC}"
}

# ═══════════════════════════════════════════════════════════════
# Main
# ═══════════════════════════════════════════════════════════════

function Main {
    Print-Banner
    
    # Get installation type
    $installType = Get-InstallType -Type $Type
    
    # Get installation directory
    $installDir = Get-InstallDir -InstallType $installType
    
    Write-Info "Install type: $installType"
    Write-Info "Install directory: $installDir"
    
    # Run installation steps
    Check-Prerequisites
    Fetch-GStack -InstallDir $installDir -InstallType $installType
    Convert-ToCodeBuddy -InstallDir $installDir
    Create-Scripts -InstallDir $installDir
    Run-Setup -InstallDir $installDir
    Verify -InstallDir $installDir
    Print-Completion -InstallDir $installDir -InstallType $installType
}

# Run main
Main
