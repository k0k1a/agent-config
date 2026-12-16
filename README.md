# agent-config

个人 Codex 用户规则和跨项目技能。仓库中的文件是维护入口，安装后修改会直接反映到用户目录。切换分支也会影响这些文件，请保持仓库路径稳定。

| 仓库文件 | 用户级链接 |
| --- | --- |
| [codex/AGENTS.md](codex/AGENTS.md) | `$CODEX_HOME/AGENTS.md`，默认 `~/.codex/AGENTS.md` |
| [skills/dev-flow](skills/dev-flow/SKILL.md) | `~/.agents/skills/dev-flow` |

## 安装

在仓库根目录运行。安装使用绝对路径软链接。已正确链接的项目会跳过，遇到其他同名文件或链接时停止，之前成功的项目保留。已有配置请先比较并备份，再决定是否迁移。

```bash
./install.sh              # 用户规则和全部技能
./install.sh dev-flow     # 只安装指定技能
./install.sh AGENTS.md    # 只安装用户规则
```

新增技能后再次安装。移动仓库或恢复原配置前，用 readlink 核实链接目标，仅移除对应链接，保留仓库源文件。请勿把凭据和本机私密配置放入仓库。

## 使用 dev-flow

- 用「$dev-flow 讨论关注列表、设置可见性和删除接口，先保存讨论结果」记录草稿。
- 确认需求后，明确的小任务直接建清单。复杂需求可以另开会话说「$dev-flow 拆分 forum-follow 的任务」。
- 用「开始 T02」「T02 完成」「查看进度」控制节奏。验收后明确确认结束。

每次开发的过程文档保存在业务项目的 `development/<需求名>/`。技能及用户规则不随业务项目复制。
