<!-- omit in toc -->
<div align="center">

# GStack for CodeBuddy

<p align="center">

<img src="https://img.shields.io/github/stars/1ncludeSteven/gstack-codebuddy" alt="stars">
<img src="https://img.shields.io/github/forks/1ncludeSteven/gstack-codebuddy" alt="forks">
<img src="https://img.shields.io/github/license/1ncludeSteven/gstack-codebuddy" alt="license">
<img src="https://img.shields.io/github/last-commit/1ncludeSteven/gstack-codebuddy" alt="last-commit">

</p>

> One-command installation of **GStack** (Garry Tan's AI development workflow) for **CodeBuddy IDE**

[English](README.md) | [中文说明](README_ZH.md)

</div>

---

## 🚀 Quick Install

```bash
# Project-level (current project)
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --project

# User-level (all projects)
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --user

# Update existing installation
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --update
```

---

## ✨ Features

<div align="center">

| Category | Skills | Description |
|:---------|:------:|:------------|
| 🧠 **Product Planning** | 5 | CEO, Eng Manager, Designer reviews |
| 🎨 **Design** | 4 | Full design system, HTML generation |
| 🔧 **Development** | 4 | Code review, debugging, security |
| 🧪 **Testing** | 3 | QA automation, browser testing |
| 🚀 **Release** | 4 | Deploy, monitor, benchmark |
| 📝 **Documentation** | 1 | Auto-sync project docs |
| 🔄 **Process** | 2 | Team retros, memory |
| 🛡️ **Safety** | 4 | Warning, lock, guard |
| 🔧 **Tools** | 4 | Chrome control, cookies, deploy |

</div>

**Total: 31 Specialized AI Agents**

---

## 📋 Available Skills

### 🧠 Product Planning
| Skill | Role |
|:------|:-----|
| `/office-hours` | YC Office Hours - Product brainstorming |
| `/plan-ceo-review` | CEO/Founder - Product strategy |
| `/plan-eng-review` | Eng Manager - Architecture review |
| `/plan-design-review` | Senior Designer - Design audit |
| `/autoplan` | Review Pipeline - Auto planning |

### 🎨 Design
| Skill | Role |
|:------|:-----|
| `/design-consultation` | Design Partner - Full design system |
| `/design-shotgun` | Design Explorer - Multiple options |
| `/design-html` | Design Engineer - HTML generation |
| `/design-review` | Designer Who Codes - Review + fixes |

### 🔧 Development
| Skill | Role |
|:------|:-----|
| `/review` | Staff Engineer - Code review |
| `/investigate` | Debugger - Root cause analysis |
| `/codex` | Second Opinion - Codex review |
| `/cso` | Chief Security Officer - OWASP audit |

### 🧪 Testing
| Skill | Role |
|:------|:-----|
| `/qa` | QA Lead - Auto testing + fix |
| `/qa-only` | QA Reporter - Bug reports |
| `/browse` | QA Engineer - Browser automation |

### 🚀 Release
| Skill | Role |
|:------|:-----|
| `/ship` | Release Engineer - Open PR |
| `/land-and-deploy` | Release Engineer - Deploy + verify |
| `/canary` | SRE - Post-deploy monitoring |
| `/benchmark` | Performance Engineer - Benchmarks |

### 📝 Documentation
| Skill | Role |
|:------|:-----|
| `/document-release` | Technical Writer - Sync docs |

### 🔄 Process
| Skill | Role |
|:------|:-----|
| `/retro` | Eng Manager - Team retro |
| `/learn` | Memory - Project memory |

### 🛡️ Safety
| Skill | Role |
|:------|:-----|
| `/careful` | Safety Guardrails - Warnings |
| `/freeze` | Edit Lock - Boundary lock |
| `/guard` | Full Safety - Maximum safety |
| `/unfreeze` | Unlock - Remove lock |

### 🔧 Tools
| Skill | Role |
|:------|:-----|
| `/connect-chrome` | Chrome Controller |
| `/setup-browser-cookies` | Session Manager |
| `/setup-deploy` | Deploy Configurator |
| `/gstack-upgrade` | Self-Updater |

---

## 🏗️ How It Works

```
.codebuddy/
└── skills/
    └── gstack/
        ├── SKILL.md          # Main entry
        ├── install.sh         # Installer
        ├── setup-codebuddy   # Setup script
        └── [GStack files...]
```

1. **Clone**: Script clones GStack from GitHub
2. **Convert**: Creates CodeBuddy-compatible SKILL.md
3. **Setup**: Creates symlink to CodeBuddy skills directory
4. **Ready**: Restart CodeBuddy to use GStack skills

---

## 📦 Requirements

- [CodeBuddy IDE](https://copilot.tencent.com/ide/) installed
- Git
- Bash (Linux/macOS) or PowerShell (Windows)

---

## 💻 Windows Installation

### Option 1: PowerShell (Recommended for Windows)

```powershell
# Download the installer
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.ps1" -OutFile "install.ps1"

# Project-level install
.\install.ps1 -Type Project

# User-level install (all projects)
.\install.ps1 -Type User

# Update existing installation
.\install.ps1 -Type Update
```

### Option 2: Git Bash / WSL

If you have Git Bash or WSL installed, you can use the Bash installer:

```bash
# Project-level
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --project

# User-level
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --user
```

> **Note:** On Windows, CodeBuddy typically stores config at `%USERPROFILE%\.codebuddy`

---

## 🔄 Auto Sync

This repository includes a GitHub Actions workflow that automatically syncs with GStack daily. When GStack updates, the workflow:

1. Detects new commits
2. Pulls latest GStack changes
3. Creates a new release tag

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

MIT License - Same as original [GStack](https://github.com/garrytan/gstack)

---

<div align="center">

**Stars are welcome!** ⭐

</div>
