# GStack for CodeBuddy IDE

[中文说明 (Chinese)](README_ZH.md)

One-command installation of [GStack](https://github.com/garrytan/gstack) (Garry Tan's AI development workflow - 31 specialized AI agents) for CodeBuddy IDE.

## Quick Install

### One-Liner (Recommended)

```bash
# Project-level (current project only)
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --project

# User-level (all projects)
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --user
```

### Manual Install

```bash
# Clone this repository
git clone https://github.com/[YOUR-USER]/gstack-codebuddy.git
cd gstack-codebuddy

# Run installer
./install.sh --project    # For current project
# OR
./install.sh --user     # For all projects
```

## Update GStack

When GStack updates, simply run:

```bash
# Auto-detect and update
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --update

# Or from existing installation
cd .codebuddy/skills/gstack
./update-gstack
```

## What is GStack?

GStack transforms AI coding assistants into a virtual engineering team with **31 specialized roles**:

### Product Planning (5)
| Skill | Role | Description |
|-------|------|-------------|
| `/office-hours` | YC Office Hours | Product brainstorming with six forcing questions |
| `/plan-ceo-review` | CEO/Founder | Strategic product review |
| `/plan-eng-review` | Eng Manager | Architecture & data flow review |
| `/plan-design-review` | Senior Designer | Design quality audit |
| `/autoplan` | Review Pipeline | Automated planning pipeline |

### Design (4)
| Skill | Role | Description |
|-------|------|-------------|
| `/design-consultation` | Design Partner | Full design system creation |
| `/design-shotgun` | Design Explorer | Multiple design exploration |
| `/design-html` | Design Engineer | Production HTML generation |
| `/design-review` | Designer Who Codes | Design review + fixes |

### Development (4)
| Skill | Role | Description |
|-------|------|-------------|
| `/review` | Staff Engineer | Code review, find bugs |
| `/investigate` | Debugger | Root cause debugging |
| `/codex` | Second Opinion | OpenAI Codex review |
| `/cso` | Chief Security Officer | Security audit (OWASP + STRIDE) |

### Testing (3)
| Skill | Role | Description |
|-------|------|-------------|
| `/qa` | QA Lead | Auto testing + fix + regression |
| `/qa-only` | QA Reporter | Bug reports only |
| `/browse` | QA Engineer | Browser automation |

### Release (4)
| Skill | Role | Description |
|-------|------|-------------|
| `/ship` | Release Engineer | Push PR |
| `/land-and-deploy` | Release Engineer | Merge + deploy + verify |
| `/canary` | SRE | Post-deploy monitoring |
| `/benchmark` | Performance Engineer | Performance testing |

### Documentation (1)
| Skill | Role | Description |
|-------|------|-------------|
| `/document-release` | Technical Writer | Sync project docs |

### Process (2)
| Skill | Role | Description |
|-------|------|-------------|
| `/retro` | Eng Manager | Team weekly retro |
| `/learn` | Memory | Project memory management |

### Safety (4)
| Skill | Role | Description |
|-------|------|-------------|
| `/careful` | Safety Guardrails | Danger command warnings |
| `/freeze` | Edit Lock | Edit boundary lock |
| `/guard` | Full Safety | Maximum safety mode |
| `/unfreeze` | Unlock | Remove lock |

### Tools (4)
| Skill | Role | Description |
|-------|------|-------------|
| `/connect-chrome` | Chrome Controller | Real Chrome control |
| `/setup-browser-cookies` | Session Manager | Cookie import |
| `/setup-deploy` | Deploy Configurator | Deploy configuration |
| `/gstack-upgrade` | Self-Updater | Auto-updater |

## How It Works

### Directory Structure

```
.codebuddy/
└── skills/
    └── gstack/          ← GStack installed here
        ├── SKILL.md              # Main skill definition
        ├── setup-codebuddy       # Setup script
        ├── update-gstack         # Update script
        └── [GStack files...]
```

### Installation Flow

1. **Clone**: Script clones GStack from GitHub
2. **Convert**: Creates CodeBuddy-compatible SKILL.md
3. **Setup**: Creates symlink to CodeBuddy skills directory
4. **Ready**: Restart CodeBuddy to use GStack skills

### Update Flow

1. **Detect**: Script checks for new GStack commits
2. **Pull**: Pulls latest changes from GStack repository
3. **Sync**: Updates CodeBuddy-compatible files
4. **Ready**: Restart CodeBuddy to use updated skills

## Requirements

- CodeBuddy IDE installed
- Git
- Bash shell (Linux/macOS/Windows with WSL)

## Auto-Sync

This repository includes a GitHub Actions workflow that automatically syncs with GStack daily. When GStack updates, the workflow:

1. Detects new commits
2. Pulls latest GStack changes
3. Updates CodeBuddy-compatible files
4. Creates a new release tag

## License

MIT - Same as original [GStack](https://github.com/garrytan/gstack)

---

**Credit**: [Garry Tan](https://twitter.com/garrytan), President & CEO of Y Combinator
