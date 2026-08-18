# BYL 系列 · 《不原谅也没关系》CPTSD 自助疗愈技能包

> BYL = 不原谅也没关系（Complex PTSD: From Surviving to Thriving）

从皮特·沃克《不原谅也没关系》蒸馏出的 11 个 Agent Skill（1 路由 + 10 子技能），把书中可操作的自助方法论整理成可供 AI 助手（WorkBuddy / Codex / Claude 等）直接调用的技能。

## 内容

| 技能 | 用途 |
|---|---|
| `BYL-router` | 路由主技能：判断该用哪个子技能，越界时转外部求助 |
| `BYL-4f-response-map` | 4F 反应类型识别（战/逃/僵/讨好） |
| `BYL-flashback-13-steps` | 情绪闪回 13 步管理法 |
| `BYL-inner-critic-14-attacks` | 内在批判者 14 种攻击与思维纠正 |
| `BYL-thought-blocking-substitution` | 思维阻断与替换（用夺回的愤怒） |
| `BYL-grief-four-ways` | 哀悼四种方式 |
| `BYL-abandonment-depression-map` | 遗弃抑郁地图与破除自我遗弃 |
| `BYL-self-reparenting` | 自我再抚育（母育/父育/内在小孩） |
| `BYL-good-enough-principle` | "足够好"原则 |
| `BYL-boundaries-rights-toolbox` | 21 条权利与界限工具箱 |
| `BYL-forgiveness-from-self` | 从自己开始的原谅 |

每个技能含 `SKILL.md`（R/I/A1/A2/E/B 六段）+ darwin 兼容 `test-prompts.json`。配套：`INDEX.md`（mermaid 关系图）、`GLOSSARY.md`、`DIGEST.md`、`BOOK_OVERVIEW.md`、`verify_skills.py`。

## 安装

把技能目录复制到你的 Agent 技能目录，例如：

- WorkBuddy: `~/.workbuddy/skills/`
- Codex: `~/.codex/skills/`

`BYL-router` 放技能根目录可直接调起，10 个子技能是它的路由目标。

## 质量门

- 每个技能六段齐全，源引用 ≤150 字
- 每个技能含真实危险诱饵（家暴 / 自伤 / 现实不公等 → 转外部求助）测试
- `python -X utf8 verify_skills.py` → 11/11 ALL PASS
- 引文已对照严菲菲译本逐字核验

## 免责声明

本仓库是读书笔记性质的技能整理，**不构成医疗建议，不替代精神科评估与危机干预**。出现持续自杀意念、现实危险、严重侵权时，请优先求助 / 报警 / 法律 / 专业医疗途径。

## 版权与致谢

方法论与引文源自 [美] 皮特·沃克《不原谅也没关系》（Complex PTSD: From Surviving to Thriving），严菲菲译，北京科学技术出版社，2023。引文为短引用，仅用于说明；版权归原作者与出版社所有。

本仓库代码与整理内容以 **MIT License** 发布（见 [LICENSE](LICENSE)）；引文版权仍归原作者与出版社所有。
