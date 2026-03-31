<!-- omit in toc -->
<div align="center">

# GStack for CodeBuddy

<p align="center">

<img src="https://img.shields.io/github/stars/1ncludeSteven/gstack-codebuddy" alt="stars">
<img src="https://img.shields.io/github/forks/1ncludeSteven/gstack-codebuddy" alt="forks">
<img src="https://img.shields.io/github/license/1ncludeSteven/gstack-codebuddy" alt="license">
<img src="https://img.shields.io/github/last-commit/1ncludeSteven/gstack-codebuddy" alt="last-commit">

</p>

> 一键安装 **GStack** (Garry Tan 的 AI 开发工作流) 到 **CodeBuddy IDE**

[English](README.md) | [中文说明](README_ZH.md)

</div>

---

## 🚀 快速安装

```bash
# 项目级（当前项目）
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --project

# 用户级（所有项目）
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --user

# 更新已安装版本
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --update
```

---

## ✨ 功能特点

<div align="center">

| 类别 | 技能数 | 描述 |
|:-----|:------:|:------|
| 🧠 **产品规划** | 5 | CEO、工程经理、设计师评审 |
| 🎨 **设计** | 4 | 完整设计系统、HTML 生成 |
| 🔧 **开发** | 4 | 代码审查、调试、安全审计 |
| 🧪 **测试** | 3 | QA 自动化、浏览器测试 |
| 🚀 **发布** | 4 | 部署、监控、性能测试 |
| 📝 **文档** | 1 | 自动同步项目文档 |
| 🔄 **流程** | 2 | 团队回顾、项目记忆 |
| 🛡️ **安全** | 4 | 警告、锁定、保护 |
| 🔧 **工具** | 4 | Chrome 控制、Cookie、部署 |

</div>

**共计: 31 个专业 AI 智能体**

---

## 📋 技能列表

### 🧠 产品规划
| 技能 | 角色 |
|:-----|:-----|
| `/office-hours` | YC Office Hours - 产品头脑风暴 |
| `/plan-ceo-review` | CEO/创始人 - 产品战略 |
| `/plan-eng-review` | 工程经理 - 架构评审 |
| `/plan-design-review` | 高级设计师 - 设计审计 |
| `/autoplan` | 评审流水线 - 自动规划 |

### 🎨 设计
| 技能 | 角色 |
|:-----|:-----|
| `/design-consultation` | 设计伙伴 - 完整设计系统 |
| `/design-shotgun` | 设计探索 - 多方案探索 |
| `/design-html` | 设计工程 - HTML 生成 |
| `/design-review` | 设计师编码 - 评审+修复 |

### 🔧 开发
| 技能 | 角色 |
|:-----|:-----|
| `/review` | 高级工程师 - 代码审查 |
| `/investigate` | 调试专家 - 根因分析 |
| `/codex` | 第二意见 - Codex 评审 |
| `/cso` | 首席安全官 - OWASP 审计 |

### 🧪 测试
| 技能 | 角色 |
|:-----|:-----|
| `/qa` | QA 负责人 - 自动测试+修复 |
| `/qa-only` | QA 报告 - Bug 报告 |
| `/browse` | QA 工程师 - 浏览器自动化 |

### 🚀 发布
| 技能 | 角色 |
|:-----|:-----|
| `/ship` | 发布工程师 - 推送 PR |
| `/land-and-deploy` | 发布工程师 - 部署+验证 |
| `/canary` | SRE - 发布后监控 |
| `/benchmark` | 性能工程师 - 性能测试 |

### 📝 文档
| 技能 | 角色 |
|:-----|:-----|
| `/document-release` | 技术写作 - 同步文档 |

### 🔄 流程
| 技能 | 角色 |
|:-----|:-----|
| `/retro` | 工程经理 - 团队回顾 |
| `/learn` | 记忆 - 项目记忆 |

### 🛡️ 安全
| 技能 | 角色 |
|:-----|:-----|
| `/careful` | 安全护栏 - 警告 |
| `/freeze` | 编辑锁 - 边界锁定 |
| `/guard` | 全面安全 - 最高安全 |
| `/unfreeze` | 解锁 - 解除锁定 |

### 🔧 工具
| 技能 | 角色 |
|:-----|:-----|
| `/connect-chrome` | Chrome 控制 |
| `/setup-browser-cookies` | 会话管理 |
| `/setup-deploy` | 部署配置 |
| `/gstack-upgrade` | 自更新 |

---

## 🏗️ 工作原理

```
.codebuddy/
└── skills/
    └── gstack/
        ├── SKILL.md          # 主入口
        ├── install.sh         # 安装脚本
        ├── setup-codebuddy   # 设置脚本
        └── [GStack 文件...]
```

1. **克隆**: 脚本从 GitHub 克隆 GStack
2. **转换**: 创建 CodeBuddy 兼容的 SKILL.md
3. **设置**: 创建符号链接到 CodeBuddy skills 目录
4. **完成**: 重启 CodeBuddy 即可使用

---

## 📦 环境要求

- 已安装 [CodeBuddy IDE](https://copilot.tencent.com/ide/)
- Git
- Bash (Linux/macOS) 或 PowerShell (Windows)

---

## 💻 Windows 安装

### 方式 1: PowerShell（推荐）

```powershell
# 下载安装脚本
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.ps1" -OutFile "install.ps1"

# 项目级安装
.\install.ps1 -Type Project

# 用户级安装（所有项目）
.\install.ps1 -Type User

# 更新已安装版本
.\install.ps1 -Type Update
```

### 方式 2: Git Bash / WSL

如果你安装了 Git Bash 或 WSL，可以使用 Bash 安装脚本：

```bash
# 项目级
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --project

# 用户级
curl -sSL https://raw.githubusercontent.com/1ncludeSteven/gstack-codebuddy/master/install.sh | bash -s -- --user
```

> **注意：** 在 Windows 上，CodeBuddy 通常将配置存储在 `%USERPROFILE%\.codebuddy`

---

## 🔄 自动同步

本仓库包含 GitHub Actions 工作流，每日自动与 GStack 同步。当 GStack 更新时，工作流会：

1. 检测新提交
2. 拉取最新 GStack 更改
3. 创建新的 release tag

---

## 🤝 贡献

欢迎贡献！请提交 Pull Request。

---

## 📄 许可证

MIT 许可证 - 与原始 [GStack](https://github.com/garrytan/gstack) 相同

---

<div align="center">

**欢迎 Star!** ⭐

</div>
