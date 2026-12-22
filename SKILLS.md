# Skill 清单（装了什么、从哪里来）

每装一个新 skill，就在下面表格加一行。`install-global.sh` 会按这张表，直接从来源仓库下载到电脑上。
表格格式不要改：6 列，用 `|` 分隔，名称和路径写在反引号里。

| 名称 | 来源仓库 | 仓库内路径 | 加入日期 | 用途 |
|---|---|---|---|---|
| `ui-ux-pro-max` | nextlevelbuilder/ui-ux-pro-max-skill | `.claude/skills/ui-ux-pro-max` | 2026-11-19 | 新做界面：先挑风格、配色、字体、布局 |
| `frontend-design` | anthropics/skills | `skills/frontend-design` | 2026-11-19 | Anthropic 官方的前端设计指引（点名才用） |
| `impeccable` | pbakaus/impeccable | `.claude/skills/impeccable` | 2026-11-19 | 优化、润色、检查已有界面 |
| `taste-skill` | Leonxlnx/taste-skill | `skills/taste-skill` | 2026-11-19 | 反 AI 味的网站设计（点名才用，约 120MB） |
| `ponytail` | DietrichGebert/ponytail | `skills/ponytail` | 2026-11-22 | 懒人资深工程师：写最少的代码 |
| `ponytail-review` | DietrichGebert/ponytail | `skills/ponytail-review` | 2026-11-22 | 检查一次代码改动 |
| `ponytail-audit` | DietrichGebert/ponytail | `skills/ponytail-audit` | 2026-11-22 | 检查整个项目的质量 |
| `ponytail-debt` | DietrichGebert/ponytail | `skills/ponytail-debt` | 2026-11-22 | 列出代码里的偷懒捷径 |
| `ponytail-gain` | DietrichGebert/ponytail | `skills/ponytail-gain` | 2026-11-22 | 展示节省效果 |
| `ponytail-help` | DietrichGebert/ponytail | `skills/ponytail-help` | 2026-11-22 | 使用说明 |

另外装的不是 skill 的工具：

- Codegraph（`colbymchenry/codegraph`，MCP 服务器，2026-11-19）：分析代码结构。云端用 `.mcp.json` 接入，电脑上用 `npx @colbymchenry/codegraph` 安装。
