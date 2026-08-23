# BYL Toolkit · 《不原谅也没关系》CPTSD 自我疗愈技能（11 合 1）

> BYL = 不原谅也没关系（Complex PTSD: From Surviving to Thriving）

从皮特·沃克《不原谅也没关系》蒸馏出的**单文件技能包** `BYL-cptsd-toolkit`：一个 skill 覆盖全书十个核心方法，先在「主诉导航」定位你的情况，再跳到对应模块执行，无需在多个 skill 之间切换。

## 内容

`BYL-cptsd-toolkit/`（SKILL.md + test-prompts.json）：

- **主诉导航**：11 种主诉信号 → 对应模块
- **模块 1–10**（各自保留 R/I/A1/A2/E/B 六段）：
  1. 情绪闪回 13 步管理法
  2. 4F 反应类型识别（战/逃/僵/讨好）
  3. 内在批判者 14 种攻击与思维纠正
  4. 思维阻断与替换（用夺回的愤怒）
  5. 哀悼四方式
  6. 遗弃抑郁地图
  7. 自我再抚育（母育/父育/内在小孩）
  8. "足够好"原则
  9. 界限与权利工具箱（21 条权利）
  10. 从自己开始的原谅
- **全局边界与安全护栏**：真实危险 / 自杀意念 / 家暴一律转危机干预，不替代专业治疗

配套资料：`GLOSSARY.md`、`DIGEST.md`、`BOOK_OVERVIEW.md`（阅读背景，非技能本体）。

> 本仓库前身是 11 个独立 BYL-* skill（1 路由 + 10 子技能），应"一个 skill 解决问题"的需求合并为单文件；原拆分版仅保留在 git 历史中。

## 一键部署（推荐）

仓库自带跨平台部署脚本，自动检测已安装的 AI Agent（Codex / WorkBuddy / Claude Code / `~/.agents`）并把 `BYL-cptsd-toolkit` 装进对应技能目录：

Windows PowerShell：

```powershell
.\install.ps1
```

macOS / Linux（或 Git Bash）：

```bash
./install.sh
```

常用参数：

```powershell
.\install.ps1 -Agent codex        # 只部署到 Codex
.\install.ps1 -Agent custom -Dir D:\my-skills   # 自定义目录
.\install.ps1 -Force              # 覆盖已安装的旧版本
.\install.ps1 -Uninstall          # 卸载
.\install.ps1 -List               # 查看检测到的技能目录
```

## 手动安装

把 `BYL-cptsd-toolkit/` 整个目录复制到你的 Agent 技能目录，例如：

- WorkBuddy: `~/.workbuddy/skills/`
- Codex: `~/.codex/skills/`
- Claude Code: `~/.claude/skills/`

## 质量门

- 10 个模块六段齐全，源引用 ≤150 字
- test-prompts.json 含真实危险诱饵（家暴 / 自伤 / 现实不公等 → 转外部求助）与跨模块混淆 edge_case
- 引文已对照严菲菲译本逐字核验

## 免责声明

本仓库是读书笔记性质的技能整理，**不构成医疗建议，不替代精神科评估与危机干预**。出现持续自杀意念、现实危险、严重侵权时，请优先求助 / 报警 / 法律 / 专业医疗途径。

## 版权与致谢

方法论与引文源自 [美] 皮特·沃克《不原谅也没关系》（Complex PTSD: From Surviving to Thriving），严菲菲译，北京科学技术出版社，2023。引文为短引用，仅用于说明；版权归原作者与出版社所有。

本仓库代码与整理内容以 **MIT License** 发布（见 [LICENSE](LICENSE)）；引文版权仍归原作者与出版社所有。
