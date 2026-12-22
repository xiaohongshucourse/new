# 发给 Codex / Claude 的安装指令（复制下面整段）

请帮我在这台电脑上安装一套 AI skill 和规则，让 Codex 和 Claude Code 在所有项目里都能用：

1. GitHub 仓库：https://github.com/xiaohongshucourse/new ，分支：`ccr-74f0be78-e0b5gz`（还没合并进主分支，所以必须用这个分支）。
2. 把它下载到本机：`git clone -b ccr-74f0be78-e0b5gz https://github.com/xiaohongshucourse/new.git`
3. 进入下载好的文件夹，运行安装脚本。我的是 Windows，所以用：`powershell -ExecutionPolicy Bypass -File install-global.ps1`（需要电脑上已装 git；没有的话先装 Git for Windows）。
4. 仓库里不存 skill 本身，只有清单 `SKILLS.md`（记录装了哪些 skill、来源仓库）。脚本会按清单从各个作者的 GitHub 直接下载（约 130MB，需要几分钟），装到 `~/.claude/skills`（Claude 用）和 `~/.agents/skills`（Codex 用），并把规则写入 `~/.claude/CLAUDE.md` 和 `~/.codex/AGENTS.md`。
5. 脚本最后会用 pip 从 GitHub 安装 earshot 音效工具（约 440MB，需要 Python 3.10 以上；没有 Python 的话它会提示，先去 python.org 装好再重跑脚本）。
6. 装好后告诉我：装了哪些 skill、规则有没有写进去。然后读一遍 `AGENTS.md`，确认你知道里面的规则，之后照着做。

清单里共 33 个 skill，详见 `SKILLS.md`。
以后每装一个新 skill，都要在 `SKILLS.md` 加一行记录。以后我说"更新 skill 和规则"，你就在这个文件夹里 `git pull`，再运行一次 `install-global.ps1`。
