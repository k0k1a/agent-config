# agent-config

个人 Codex 用户规则和跨项目技能。仓库中的文件是维护入口，安装后修改会直接反映到用户目录。切换分支也会影响这些文件，请保持仓库路径稳定。

| 仓库文件 | 用户级链接 |
| --- | --- |
| [codex/AGENTS.md](codex/AGENTS.md) | `$CODEX_HOME/AGENTS.md`，默认 `~/.codex/AGENTS.md` |
| [skills/dev-flow](skills/dev-flow/SKILL.md) | `~/.cc-switch/skills/dev-flow` |

## 安装

在仓库根目录运行。安装使用绝对路径软链接。已正确链接的项目会跳过，遇到其他同名文件或链接时停止，之前成功的项目保留。已有配置请先比较并备份，再决定是否迁移。

```bash
./install.sh              # 用户规则和全部技能
./install.sh dev-flow     # 只安装指定技能
./install.sh AGENTS.md    # 只安装用户规则
```

## 通过 CC Switch 分发技能

使用 CC Switch 默认存储目录 `~/.cc-switch/skills`。脚本只创建文件系统链接，不写入 CC Switch 数据库。首次使用时，先在 CC Switch 中导入或安装并登记同名技能。将已有副本与仓库比较，确认一致后移到技能目录外备份，再运行 `./install.sh dev-flow`。

在 CC Switch 中为目标工具启用技能。使用「只用软链接」或确认「自动」模式实际创建了链接。通过软链接分发的工具会直接读取仓库内容，复制模式需要重新同步。迁移后用 `readlink` 核对各工具的链接，再移除旧的 `~/.agents/skills/dev-flow` 仓库链接，避免 Codex 重复加载。

日常只在仓库中修改技能。通过 CC Switch 更新、卸载或切换存储位置后，重新检查链接。移动仓库或恢复原配置前，用 `readlink` 核实链接目标，仅移除对应链接，保留仓库源文件。请勿把凭据和本机私密配置放入仓库。

## 使用 dev-flow

- 用「$dev-flow 讨论关注列表、设置可见性和删除接口，先保存讨论结果」记录草稿。
- 确认需求后，明确的小任务直接建清单。复杂需求可以另开会话说「$dev-flow 拆分 forum-follow 的任务」。
- 用「开始 T02」「T02 完成」「查看进度」控制节奏。验收后明确确认结束。

每次开发的过程文档保存在业务项目的 `development/<需求名>/`。技能及用户规则不随业务项目复制。
