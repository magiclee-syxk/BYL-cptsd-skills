#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""压力测试：校验 11 个 skill 是否满足 cangjie-skill 质量红线。"""
import json, os, re, glob

BASE = os.path.dirname(os.path.abspath(__file__))
SKILLS = ["BYL-router","BYL-4f-response-map","BYL-flashback-13-steps",
          "BYL-inner-critic-14-attacks","BYL-thought-blocking-substitution","BYL-grief-four-ways",
          "BYL-abandonment-depression-map","BYL-self-reparenting","BYL-good-enough-principle",
          "BYL-boundaries-rights-toolbox","BYL-forgiveness-from-self"]

REQUIRED_SECTIONS = ["## R — 原文", "## I — 方法论骨架", "## A1 — 书中的应用",
                     "## A2 — 触发场景", "## E — 可执行步骤", "## B — 边界"]
FM_FIELDS = ["name","description","source_book","source_chapter","tags","related_skills"]

report = []
all_pass = True

for slug in SKILLS:
    path = os.path.join(BASE, slug, "SKILL.md")
    tp = os.path.join(BASE, slug, "test-prompts.json")
    issues = []
    # --- SKILL.md checks ---
    if not os.path.exists(path):
        issues.append("SKILL.md 缺失")
        report.append((slug, False, issues))
        all_pass = False
        continue
    txt = open(path, encoding="utf-8").read()
    # frontmatter
    m = re.match(r"^---\n(.*?)\n---\n", txt, re.S)
    if not m:
        issues.append("frontmatter 缺失")
    else:
        fm = m.group(1)
        for f in FM_FIELDS:
            if not re.search(r"^%s:" % re.escape(f), fm, re.M):
                issues.append(f"frontmatter 缺字段 {f}")
        # description trigger 信号
        dm = re.search(r"description:\s*\|(.*?)\n\w+:", fm, re.S)
        if dm and "trigger" not in dm.group(1) and "关键 trigger" not in dm.group(1):
            issues.append("description 未含 trigger 信号")
    # sections
    for sec in REQUIRED_SECTIONS:
        if sec not in txt:
            issues.append(f"缺段 {sec}")
    # source quote length (first blockquote in R section)
    rm = re.search(r"## R — 原文.*?\n(>.*?)\n\n", txt, re.S)
    if rm:
        quote = rm.group(1)
        # strip "> " prefixes
        cleaned = re.sub(r"^>\s?", "", quote, flags=re.M)
        if len(cleaned) > 150:
            issues.append(f"源引用 {len(cleaned)} 字 > 150")
    else:
        issues.append("R 段找不到引用块")
    # --- test-prompts.json checks ---
    if not os.path.exists(tp):
        issues.append("test-prompts.json 缺失")
    else:
        try:
            data = json.load(open(tp, encoding="utf-8"))
            for k in ["should_trigger","should_not_trigger","edge_case"]:
                if k not in data:
                    issues.append(f"test 缺键 {k}")
            st = data.get("should_trigger", [])
            snt = data.get("should_not_trigger", [])
            ec = data.get("edge_case", [])
            if len(st) < 3: issues.append("should_trigger < 3")
            if len(snt) < 2: issues.append("should_not_trigger < 2")
            # bait test: at least one should_not_trigger mentions real danger / 越界场景
            bait_kw = ["真实危险","真实安全","现实","专业标准","侵权","报警","司法","法律实务","家暴","自杀","真实不公","严重侵权"]
            baits = [s for s in snt if any(k in s for k in bait_kw)]
            if not baits: issues.append("缺真实危险/越界诱饵(bait)测试")
            if len(ec) < 1: issues.append("edge_case < 1")
        except Exception as e:
            issues.append(f"test JSON 解析失败: {e}")
    # --- cross-reference checks ---
    sibling = set(SKILLS)
    fm_slugs = set()
    if m:
        fm_slugs = set(re.findall(r"slug:\s*(BYL-[a-z0-9-]+)", m.group(1)))
    body_txt = txt.split("---", 2)[2] if txt.startswith("---") else txt
    body_slugs = set(re.findall(r"BYL-[a-z0-9-]+", body_txt)) - {slug}
    dead = sorted((fm_slugs | body_slugs) - sibling)
    if dead:
        issues.append("交叉引用断链: " + ", ".join(dead))
    unregistered = sorted(body_slugs - fm_slugs)
    if unregistered:
        issues.append("正文已引用但 frontmatter related_skills 未登记: " + ", ".join(unregistered))
    ok = len(issues) == 0
    all_pass = all_pass and ok
    report.append((slug, ok, issues))

# output
lines = ["# 压力测试报告 — 《不原谅也没关系》Skill 套件", ""]
lines.append(f"校验技能数：{len(SKILLS)} ｜ 全部通过：{'是' if all_pass else '否'}")
lines.append("")
for slug, ok, issues in report:
    lines.append(f"## {slug} — {'✅ PASS' if ok else '❌ FAIL'}")
    if issues:
        for i in issues:
            lines.append(f"  - {i}")
    else:
        lines.append("  - 全部红线通过")
    lines.append("")
open(os.path.join(BASE, "test-results.md"), "w", encoding="utf-8").write("\n".join(lines))
print("\n".join(lines))
print("\nSUMMARY:", "ALL PASS" if all_pass else "SOME FAILED")
