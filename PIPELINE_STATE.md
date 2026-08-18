# PIPELINE_STATE — 《不原谅也没关系》蒸馏流水线

- 书名: 《不原谅也没关系》(Complex PTSD: From Surviving to Thriving)
- 作者: 皮特·沃克 (Pete Walker) / 译 严菲菲
- 源文件: D:/Documents/AAA书籍下载/不原谅也没关系...epub
- 工作区: books/BYL-series/
- 系列品牌: BYL-*（BYL = 「不原谅也没关系」），1 路由 + 10 子技能
- 完成时间: 2026-08-18

## 阶段进度
- [x] 阶段 0 — 整书理解 → BOOK_OVERVIEW.md
- [x] 阶段 1 — 并行提取 → candidates/frameworks.md, glossary.md, counter-examples.md
- [x] 阶段 1.5 — 三重验证 → verified.md（10 个通过，4 个淘汰）
- [x] 阶段 2 — RIA++ 构造 skill（11 个 SKILL.md + test-prompts.json）
- [x] 阶段 3 — Zettelkasten 链接 → INDEX.md（mermaid 图）+ GLOSSARY.md（11 词）
- [x] 阶段 4 — 压力测试（verify_skills.py → test-results.md，11/11 ALL PASS）
- [x] 阶段 5 — 交付 DIGEST.md + 询问安装位置

## 产出清单（books/BYL-series/）
- BOOK_OVERVIEW.md / verified.md / PIPELINE_STATE.md / DIGEST.md
- candidates/{frameworks,glossary,counter-examples}.md
- INDEX.md / GLOSSARY.md
- test-results.md / verify_skills.py
- 11 个 skill 目录（每个含 SKILL.md + test-prompts.json）：
  BYL-router, BYL-4f-response-map, BYL-flashback-13-steps,
  BYL-inner-critic-14-attacks, BYL-thought-blocking-substitution, BYL-grief-four-ways,
  BYL-abandonment-depression-map, BYL-self-reparenting, BYL-good-enough-principle,
  BYL-boundaries-rights-toolbox, BYL-forgiveness-from-self

## 质量门（cangjie-skill 红线）
- 每个 skill 含完整 R/I/A1/A2/E/B 六段 ✅
- 源引用 ≤150 字 ✅
- 含 darwin 兼容 test-prompts.json（3 should_trigger + 2 should_not_trigger[含真实危险诱饵] + 1 edge_case）✅
- description 写明 trigger 信号 ✅
- 阶段 1.5 全部通过 V1/V2/V3 三重验证 ✅
- 压力测试 11/11 全部 PASS ✅

## 下一步
- 用户确认安装位置：用户级 `~/.workbuddy/skills/` 或项目级本工作区，或仅留仓库（不安装）。
- 安装后：router 置于 skills 根目录可被直接调起；10 个子技能作为 router 的 routes-to 目标。
