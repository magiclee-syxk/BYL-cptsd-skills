# INDEX — 《不原谅也没关系》Skill 知识库

> 本索引是 10 个子技能 + 1 个路由主技能的 Zettelkasten 链接中心。所有 skill 均蒸馏自皮特·沃克《不原谅也没关系》（Complex PTSD: From Surviving to Thriving）。

## 一、路由入口

- **`BYL-router`**（主/路由技能）：判断用户需求应调用哪个子模块；越界时明确声明并给外部方向。

## 二、技能关系图（mermaid）

```mermaid
graph TD
  R[BYL-router 路由主技能] --> A[BYL-4f-response-map<br/>4F 反应类型识别]
  R --> B[BYL-flashback-13-steps<br/>情绪闪回13步管理]
  R --> C[BYL-inner-critic-14-attacks<br/>内在批判者14攻击]
  R --> D[BYL-thought-blocking-substitution<br/>思维阻断与替换]
  R --> E[BYL-grief-four-ways<br/>哀悼四方式]
  R --> F[BYL-abandonment-depression-map<br/>遗弃抑郁地图]
  R --> G[BYL-self-reparenting<br/>自我再抚育]
  R --> H[BYL-good-enough-principle<br/>足够好原则]
  R --> I[BYL-boundaries-rights-toolbox<br/>权利与界限工具箱]
  R --> J[BYL-forgiveness-from-self<br/>从自己开始的原谅]

  A -->|诊断我是哪一型| B
  B -->|第8步| C
  B -->|第8/9步| D
  B -->|第9步| E
  C -->|识别后反击| D
  C -->|先按住批判者| E
  E -->|释放旧痛| G
  F -->|破局需| C
  F -->|破局需| G
  H -->|护盾| C
  H -->|降标准| G
  I -->|对外设界限| H
  G -->|补建安全感| E
  J -->|先哀悼| E
  J -->|停止自我责怪| C
```

## 三、按疗愈逻辑的分层入口

书中疗愈是层层递进的：先懂症状 → 从最紧急的闪回入手 → 处理内在批判 → 用哀悼释放 → 重建自我结构 → 落到关系实践。

| 层 | 切入问题 | 技能 |
|---|---|---|
| 诊断 | 我的过度反应来自哪一型创伤？ | `BYL-4f-response-map` |
| 紧急 | 我正陷入闪回，怎么稳住？ | `BYL-flashback-13-steps` |
| 思维 | 脑子里有声音攻击我怎么办？ | `BYL-inner-critic-14-attacks` → `BYL-thought-blocking-substitution` |
| 情绪 | 童年的丧失怎么代谢？ | `BYL-grief-four-ways` |
| 底色 | 醒来空虚、掉进自我遗弃循环？ | `BYL-abandonment-depression-map` |
| 重建 | 怎么补做父母没给的爱与保护？ | `BYL-self-reparenting` → `BYL-good-enough-principle` |
| 关系 | 不敢拒绝、被逼原谅？ | `BYL-boundaries-rights-toolbox` → `BYL-forgiveness-from-self` |

## 四、文件清单

| slug | 类型 | SKILL.md | test-prompts.json |
|---|---|---|---|
| BYL-router | 路由 | ✅ | ✅ |
| BYL-4f-response-map | 框架 | ✅ | ✅ |
| BYL-flashback-13-steps | 协议 | ✅ | ✅ |
| BYL-inner-critic-14-attacks | 原则 | ✅ | ✅ |
| BYL-thought-blocking-substitution | 框架 | ✅ | ✅ |
| BYL-grief-four-ways | 框架 | ✅ | ✅ |
| BYL-abandonment-depression-map | 框架 | ✅ | ✅ |
| BYL-self-reparenting | 框架 | ✅ | ✅ |
| BYL-good-enough-principle | 原则 | ✅ | ✅ |
| BYL-boundaries-rights-toolbox | 原则 | ✅ | ✅ |
| BYL-forgiveness-from-self | 框架 | ✅ | ✅ |

## 五、质量门（来自 cangjie-skill 红线）

- 每个 skill 含完整 R/I/A1/A2/E/B 六段 ✅
- 源引用 ≤150 字 ✅
- 含 darwin 兼容 test-prompts.json（3 should_trigger + 2 should_not_trigger[含真实危险诱饵] + 1 edge_case）✅
- description 写明 trigger 信号 ✅
- 阶段 1.5 全部通过 V1/V2/V3 三重验证 ✅
