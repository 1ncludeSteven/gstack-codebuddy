# GStack for CodeBuddy IDE

一键安装 [GStack](https://github.com/garrytan/gstack)（Garry Tan 的 AI 开发工作流 - 31 个专业 AI 智能体）到 CodeBuddy IDE。

## 快速安装

### 推荐：一行命令

```bash
# 项目级（仅当前项目）
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --project

# 用户级（所有项目）
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --user
```

### 手动安装

```bash
# 克隆本仓库
git clone https://github.com/[YOUR-USER]/gstack-codebuddy.git
cd gstack-codebuddy

# 运行安装脚本
./install.sh --project    # 当前项目
# 或
./install.sh --user     # 用户级别
```

## 更新 GStack

当 GStack 更新后，运行：

```bash
# 自动检测并更新
curl -sSL https://raw.githubusercontent.com/[YOUR-USER]/gstack-codebuddy/main/install.sh | bash -s -- --update

# 或在已安装目录运行
cd .codebuddy/skills/gstack
./update-gstack
```

## 什么是 GStack？

GStack 将 AI 编程助手转变为虚拟工程团队，拥有 **31 个专业角色**：

### 产品规划 (5)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/office-hours` | YC Office Hours | 六问产品头脑风暴 |
| `/plan-ceo-review` | CEO/创始人 | 战略产品评审 |
| `/plan-eng-review` | 工程经理 | 架构与数据流评审 |
| `/plan-design-review` | 高级设计师 | 设计质量审计 |
| `/autoplan` | 评审流水线 | 自动化规划流水线 |

### 设计 (4)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/design-consultation` | 设计伙伴 | 完整设计系统创建 |
| `/design-shotgun` | 设计探索 | 多方案探索 |
| `/design-html` | 设计工程 | 高质量 HTML 生成 |
| `/design-review` | 设计师编码 | 设计评审 + 修复 |

### 开发 (4)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/review` | 高级工程师 | 代码评审，找 Bug |
| `/investigate` | 调试专家 | 根因调试 |
| `/codex` | 第二意见 | OpenAI Codex 评审 |
| `/cso` | 首席安全官 | 安全审计 (OWASP + STRIDE) |

### 测试 (3)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/qa` | QA 负责人 | 自动测试 + 修复 + 回归 |
| `/qa-only` | QA 报告 | 仅 Bug 报告 |
| `/browse` | QA 工程师 | 浏览器自动化 |

### 发布 (4)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/ship` | 发布工程师 | 推送 PR |
| `/land-and-deploy` | 发布工程师 | 合并 + 部署 + 验证 |
| `/canary` | SRE | 发布后监控 |
| `/benchmark` | 性能工程师 | 性能测试 |

### 文档 (1)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/document-release` | 技术写作 | 同步项目文档 |

### 流程 (2)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/retro` | 工程经理 | 团队周回顾 |
| `/learn` | 记忆 | 项目记忆管理 |

### 安全 (4)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/careful` | 安全护栏 | 危险命令警告 |
| `/freeze` | 编辑锁 | 编辑边界锁定 |
| `/guard` | 全面安全 | 最高安全模式 |
| `/unfreeze` | 解锁 | 解除锁定 |

### 工具 (4)
| 技能 | 角色 | 描述 |
|------|------|------|
| `/connect-chrome` | Chrome 控制 | 实时 Chrome 控制 |
| `/setup-browser-cookies` | 会话管理 | Cookie 导入 |
| `/setup-deploy` | 部署配置 | 部署配置 |
| `/gstack-upgrade` | 自更新 | 自动更新 |

## 工作原理

### 目录结构

```
.codebuddy/
└── skills/
    └── gstack/          ← GStack 安装位置
        ├── SKILL.md              # 主技能定义
        ├── setup-codebuddy       # 设置脚本
        ├── update-gstack         # 更新脚本
        └── [GStack 文件...]
```

### 安装流程

1. **克隆**：脚本从 GitHub 克隆 GStack
2. **转换**：创建 CodeBuddy 兼容的 SKILL.md
3. **设置**：创建符号链接到 CodeBuddy skills 目录
4. **完成**：重启 CodeBuddy 即可使用

### 更新流程

1. **检测**：脚本检查新提交
2. **拉取**：拉取 GStack 最新更改
3. **同步**：更新 CodeBuddy 兼容文件
4. **完成**：重启 CodeBuddy 使用更新后的技能

## 环境要求

- 已安装 CodeBuddy IDE
- Git
- Bash (Linux/macOS/Windows WSL)

## 自动同步

本仓库包含 GitHub Actions 工作流，每日自动与 GStack 同步。当 GStack 更新时，工作流会：

1. 检测新提交
2. 拉取最新 GStack 更改
3. 更新 CodeBuddy 兼容文件
4. 创建新的 release tag

## 许可证

MIT - 与原始 [GStack](https://github.com/garrytan/gstack) 相同

---

**作者**：[Garry Tan](https://twitter.com/garrytan)，Y Combinator 总裁兼 CEO
