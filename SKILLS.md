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
| `animate` | emilkowalski/skills | `skills/animate` | 2026-12-22 | 从头做一个动画，选对曲线、时长、属性 |
| `animate-expo` | emilkowalski/skills | `skills/animate-expo` | 2026-12-22 | 手机 App（React Native / Expo）的动画 |
| `animation-performance` | emilkowalski/skills | `skills/animation-performance` | 2026-12-22 | 让网页动画不卡顿 |
| `animation-vocabulary` | emilkowalski/skills | `skills/animation-vocabulary` | 2026-12-22 | 把模糊的动效描述翻译成准确术语 |
| `apple-design` | emilkowalski/skills | `skills/apple-design` | 2026-12-22 | 苹果风格的界面设计与流畅动效（网页版） |
| `ask-emil` | emilkowalski/skills | `skills/ask-emil` | 2026-12-22 | 问该用哪个 Emil skill（路由器，需手动调用） |
| `break-ui` | emilkowalski/skills | `skills/break-ui` | 2026-12-22 | 用极端数据测试界面会不会被玩坏 |
| `choreograph` | emilkowalski/skills | `skills/choreograph` | 2026-12-22 | 协调多个元素一起动画的顺序和重叠 |
| `emil-design-eng` | emilkowalski/skills | `skills/emil-design-eng` | 2026-12-22 | Emil 主 skill：界面细节打磨、动画决策 |
| `find-animation-opportunities` | emilkowalski/skills | `skills/find-animation-opportunities` | 2026-12-22 | 找出哪些地方该加动画，哪些不该加 |
| `fix-layout-shift` | emilkowalski/skills | `skills/fix-layout-shift` | 2026-12-22 | 修复加载时内容跳动 |
| `gestures` | emilkowalski/skills | `skills/gestures` | 2026-12-22 | 拖动、滑动、底部抽屉等手势交互 |
| `improve-animations` | emilkowalski/skills | `skills/improve-animations` | 2026-12-22 | 检查整个项目的动画，给出优先级改进方案 |
| `interrupt-ui` | emilkowalski/skills | `skills/interrupt-ui` | 2026-12-22 | 让每个动画都能被中途打断 |
| `learn-taste` | emilkowalski/skills | `skills/learn-taste` | 2026-12-22 | 把你的设计修改意见整理成规则（需手动调用） |
| `mobile-native` | emilkowalski/skills | `skills/mobile-native` | 2026-12-22 | 让网页在手机上更像原生 App |
| `pick-ui-library` | emilkowalski/skills | `skills/pick-ui-library` | 2026-12-22 | 为前端任务挑选合适的组件库 |
| `prototype` | emilkowalski/skills | `skills/prototype` | 2026-12-22 | 同时做出多个不同版本，用选择器对比 |
| `remove-animations` | emilkowalski/skills | `skills/remove-animations` | 2026-12-22 | 删掉不需要的动画 |
| `review-animations` | emilkowalski/skills | `skills/review-animations` | 2026-12-22 | 严格检查现有动画（需手动调用） |
| `ui-research` | emilkowalski/skills | `skills/ui-research` | 2026-12-22 | 动手前先研究现有产品和组件的做法 |
| `earshot` | Leonxlnx/earshot | `skills/earshot` | 2026-12-22 | 用文字描述生成音效（需要 earshot Python 工具） |
| `real-sound` | Leonxlnx/earshot | `skills/real-sound` | 2026-12-22 | 给用代码做的视频配完整音轨 |
| `book-to-skill` | virgiliojr94/book-to-skill | `.` | 2026-12-30 | 把本地的书或文档（PDF、EPUB、Word 等）提炼成 agent skill（整个仓库都会复制，约 3MB） |

另外装的不是 skill 的工具：

- Codegraph（`colbymchenry/codegraph`，MCP 服务器，2026-11-19）：分析代码结构。云端用 `.mcp.json` 接入，电脑上用 `npx @colbymchenry/codegraph` 安装。
- earshot 工具本体（`Leonxlnx/earshot`，Python 程序，2026-12-22）：上面两个 earshot skill 靠它生成声音，约 440MB。安装脚本会用 `pip install "earshot @ git+https://github.com/Leonxlnx/earshot"` 装（必须从 GitHub 装，PyPI 上的同名包是别人的项目）。需要 Python 3.10 以上；输出 ogg/mp3 另需 ffmpeg。
