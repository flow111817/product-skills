# 我的 Opencode Skills

个人 opencode skills 合集，支持一键安装。

## 包含的 Skills

| Skill | 触发命令 | 说明 |
|-------|---------|------|
| brainstorming | `/brain` | 实现前的引导式头脑风暴，一次性问清需求后直接写代码 |
| systematic-debugging | `/debug` | 系统化调试方法论，先找根因再修复 |
| frontend-design | `/design` | 独具特色的前端 UI 设计指导 |

## 安装方法

### Windows

```powershell
./install.ps1
```

### macOS / Linux

```bash
chmod +x install.sh
./install.sh
```

安装完成后**重启 opencode** 即可生效。

### 手动安装

如果不想运行脚本，也可以手动复制：

- `skills/*` → `~/.config/opencode/skills/`
- `commands/*` → `~/.config/opencode/command/`

## 使用方法

在 opencode 中输入对应命令即可激活 skill：

```
/brain 你的需求      # 启动头脑风暴
/debug 你的问题      # 启动系统化调试
/design 你的UI需求   # 启动前端设计指导
```

> 注意：这些 skill 不会自动激活，必须手动输入命令触发。

## 各 Skill 说明

### brainstorming

实现前的需求梳理流程：

1. 探索项目上下文（文件、文档、最近提交）
2. 一次性问完所有澄清问题
3. 提出 2-3 个方案供选择
4. 用户选定后，整理需求直接写代码

适合：新功能开发、组件构建、任何需要先想清楚再动手的任务。

### systematic-debugging

四阶段调试流程：

1. **根因调查** — 读错误信息、复现问题、检查变更、收集证据
2. **模式分析** — 找正常工作的例子、对比差异
3. **假设验证** — 提出假设、最小化测试
4. **实施修复** — 写测试、修根因、验证

核心原则：**先找根因，再谈修复**。

适合：Bug 排查、测试失败、异常行为、性能问题。

### frontend-design

帮助创建有特色、非模板化的前端界面：

- 大胆的美学方向选择
- 独特的字体和配色
- 高冲击力的动效
- 避免通用 AI 风格

适合：网页、落地页、仪表盘、React 组件、HTML/CSS 布局等。

## 来源与许可

| Skill | 来源 |
|-------|------|
| frontend-design | Anthropic 官方 skill，包含 LICENSE.txt |
| brainstorming | 基于 [obra/superpowers](https://github.com/obra/superpowers)，已修改为简化流程 |
| systematic-debugging | 基于 [obra/superpowers](https://github.com/obra/superpowers)，保持原版 |

## 同步更新

本仓库改动后，推送到远程：

```powershell
git add .
git commit -m "更新说明"
git push
```

另一台电脑拉取更新并重新安装：

```powershell
git pull
./install.ps1
```

---

如有问题或建议，欢迎反馈。