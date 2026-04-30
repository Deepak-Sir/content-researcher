# 🛡️ Content Researcher — God Mode Edition

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Skills](https://img.shields.io/badge/Claude-Skills-orange)](https://code.claude.com/docs/en/skills)
[![Version](https://img.shields.io/badge/version-3.0.0-blue)](https://github.com/Deepak-Sir/content-researcher/blob/main/CHANGELOG.md)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/Deepak-Sir/content-researcher/blob/main/CONTRIBUTING.md)

> **The ultimate research-verified content engine for Claude.** A fusion of the
> best ideas from every public Claude content, research, and anti-hallucination
> skill on the internet — hardened into one protocol.

**No hallucinated statistics. No invented citations. No generic AI prose. No false confidence.**

---

## ⚡ TL;DR

Forces Claude to **research, verify, and reason** before writing — every single time. Runs a 9-phase pipeline with mode-scaled depth, tiered source credibility scoring (0–100), atomic claim verification with pass/fail gates, multi-persona red-team critique, voice fingerprinting from your samples, and 24-pattern AI-tell elimination.

```
Research → Verify → Brief → Approve → Draft → Self-Critique → Red-Team → Audit → Ship
```

---

## 🚀 Quick Install

### Option 1 — Claude.ai (easiest, 30 seconds)

1. Go to **claude.ai → Projects → New Project**
2. Open **Project Instructions**
3. Copy-paste the entire contents of [`SKILL.md`](./SKILL.md) into the field
4. Save. Every chat in that project now uses the skill.

### Option 2 — Claude.ai (as an Uploaded Skill)

```bash
git clone https://github.com/Deepak-Sir/content-researcher.git
cd content-researcher
zip -r content-researcher.zip SKILL.md
```

Then in Claude.ai → **Customize → Skills → + → Upload a skill** → choose the ZIP.

### Option 3 — Claude Code

```bash
mkdir -p ~/.claude/skills/content-researcher
curl -o ~/.claude/skills/content-researcher/SKILL.md \
  https://raw.githubusercontent.com/Deepak-Sir/content-researcher/main/SKILL.md
```

Or clone the whole repo:

```bash
git clone https://github.com/Deepak-Sir/content-researcher.git ~/.claude/skills/content-researcher
```

Claude Code auto-detects and loads it on the next session.

### Option 4 — Claude API (system prompt)

Paste the contents of [`SKILL.md`](./SKILL.md) into your `system` parameter when calling the Messages API.

### Option 5 — Other AI agents (Cursor, Codex, OpenClaw, etc.)

Most agents that read SKILL.md frontmatter will pick this up. Drop `SKILL.md` into your agent's skills/instructions directory.

---

## 🎯 Why This Exists

Most "content writer" prompts and skills get Claude to *sound* researched without actually researching. They produce confident-sounding sentences with citations Claude invented mid-draft, statistics with no traceable origin, and that recognizable AI prose pattern that even your readers can now spot.

This skill enforces the opposite: **no claim enters the draft without a verified source. No source enters the verified set without passing the credibility gate. No draft leaves the pipeline without surviving the red-team review.**

It's the v1.0 [Content Researcher](https://github.com/ComposioHQ/awesome-claude-skills/tree/master/content-research-writer) skill rebuilt from the ground up, with every strong idea from the wider Claude-skills ecosystem fused in.

---

## 🧱 The 9-Phase Pipeline

```
PHASE 0  →  Mode select + Voice fingerprint + Audience-tier lock
PHASE 1  →  Topic intelligence + Competitive scoring + Keyword/intent map
PHASE 2  →  Atomic Claim Bank + Source Tier Ledger (0–100) + CiteGuard
PHASE 3  →  Research Brief checkpoint (you approve before writing)
PHASE 4  →  Drafting with 47-phrase ban list + 24-pattern AI-tell audit
PHASE 5  →  Self-critique (70-point rubric)
PHASE 6  →  Red-team review (3 adversarial personas — DEEP/ULTRADEEP only)
PHASE 7  →  Final verification checklist
PHASE 8  →  Delivery package (article + brief + claim bank + sources + audit)
```

---

## 🔥 What Makes This "God Mode"

The original v1.0 had two strong ideas: the Claim Bank and the Research Brief checkpoint. This version keeps both and adds:

| Upgrade | What It Solves |
|---|---|
| **4 research modes** (Quick / Standard / Deep / UltraDeep) | Match research effort to stakes — a tweet ≠ a white paper |
| **0–100 source credibility score** with 7 tiers | Replaces vague "high/med/low" with numbers and rules |
| **Atomic claim verification** with binary pass/fail gates | Localizes errors, prevents hallucination cascades |
| **CiteGuard checks** (URL, DOI, author traceability) | Catches fabricated citations programmatically |
| **Multi-persona red-team review** | Skeptical Practitioner + Adversarial Reviewer + Implementation Engineer attack the draft |
| **Voice fingerprinting from your samples** | Output sounds like *you*, not generic AI |
| **24-pattern AI-tell audit + 47-phrase ban list** | Beats AI detection without stripping personality |
| **Audience-calibrated source authority** | C-suite needs Gartner/McKinsey; practitioners need GitHub/trade press |
| **CORE-EEAT + GEO/AEO baked in** | Content that gets cited by ChatGPT, Perplexity, Google AI Overviews |
| **Knowledge isolation directive** | Session research wins over Claude's parametric memory |
| **Contradiction surfacing** | When sources disagree, both sides come up to you, not silently picked |
| **"I don't know" honesty protocol** | Verification > fluency. Claude says it when true. |
| **Cross-session memory tiers** | Reuse verified facts across a content series |
| **Full delivery package** | Article + brief + claim bank + rejected list + SEO bundle + audit trail |

---

## 🎚️ The Four Modes

| Mode | Sources | Verification Depth | Best For |
|---|---|---|---|
| **Quick** | 1–3 | Single-pass | Social posts, captions, short-form (<400w) |
| **Standard** *(default)* | 5–8 | Single-pass + self-critique | Blog posts, newsletters, LinkedIn long-form (400–1500w) |
| **Deep** | 10–15 | Triangulation + 1 red-team persona | Thought leadership, white papers, essays (1500–4000w) |
| **UltraDeep** | 20+ | Parallel search + full 3-persona red team + citation verification | Research reports, regulated content, publication-grade (4000w+) |

> **Auto-upgrade rule**: For any topic touching health, finance, law, public policy, or named individuals, the default upgrades to **DEEP minimum** — even if you didn't specify it.

---

## 💬 How to Trigger It

Auto-triggers on any writing intent:

```
Write a blog post about X
Draft an article on Y
Create a newsletter about Z
I need a post about...
Help me write a white paper on...
```

Or force a specific mode:

```
/research [topic]              ← runs Standard mode
/research-deep [topic]         ← forces DEEP mode
/research-ultra [topic]        ← ULTRADEEP with full red-team review
```

Or invoke specific phases:

```
/voice [paste 2-3 paragraphs of your writing]   ← lock voice fingerprint
/claimcheck [a single claim]                    ← verify one assertion
/audit [your draft]                             ← 24-pattern AI-tell scan
/humanize [AI-sounding text]                    ← rewrite to remove AI patterns
/seo [draft]                                    ← add GEO/AEO citability blocks
/redteam [draft]                                ← run 3-persona adversarial review
/sources                                        ← list all verified sources
/rejected                                       ← show all rejected claims and why
```

---

## 📋 Example Workflow

**You**: *"Write a 1200-word blog post about whether AI coding assistants actually save senior engineers time. General developer audience. Conversational tone. Here's my voice sample: [paste]."*

**Claude does**:

1. Locks voice fingerprint from your sample (Phase 0)
2. Scans top-5 ranking pieces on this topic, scores them, finds the gap (Phase 1)
3. Searches for the actual studies, surveys, productivity benchmarks (Phase 2A)
4. Builds the **Atomic Claim Bank** — verifies each statistic against primary sources with 0–100 score and pass/fail gates (Phase 2B)
5. Runs **CiteGuard** on every URL/DOI to catch fabricated citations (Phase 2C)
6. Delivers a **Research Brief** with 3 hook options, 3 title options, structure, verified facts, rejected facts, contradictions, and confidence score (Phase 3)
7. **You approve the angle.**
8. Drafts using *only* verified facts, with banned-phrase list active and voice fingerprint enforced (Phase 4)
9. Self-critiques on a 70-point rubric (Phase 5)
10. Runs final verification checklist (Phase 7)
11. Delivers: article + brief + claim bank + sources + rejected list + SEO bundle + audit trail (Phase 8)

See [`examples/`](./examples/) for a full sample workflow.

---

## 🚫 What Gets Rejected (Transparency)

If a claim can't be verified to the required tier, you see exactly what was cut and why:

```
~~"AI tools save developers 55% of their time."~~
Reason: Source traces back to a vendor blog citing an "internal study"
with no methodology, sample size, or peer review. Tier-7 (disqualified).
Found alternative claim from GitHub's 2024 productivity research with
verifiable methodology — using that instead.

~~"Stack Overflow surveys show 80% of developers use AI daily."~~
Reason: Misquoted. Actual Stack Overflow Developer Survey 2024 says 76%
"use or plan to use" — different claim. Corrected version added to bank.
```

You see the cuts. You decide whether to override.

---

## 📦 What's in the Repo

```
content-researcher/
├── SKILL.md            ← The full skill protocol (the main file — load this)
├── README.md           ← This file
├── LICENSE             ← MIT
├── CHANGELOG.md        ← Version history
├── CONTRIBUTING.md     ← How to contribute
├── examples/
│   └── sample-workflow.md   ← Full end-to-end example
└── .github/
    └── ISSUE_TEMPLATE/
        ├── bug_report.md
        └── feature_request.md
```

When in use, per article, Claude creates:

```
~/writing/[article-slug]/
├── final.md
├── research-brief.md
├── claim-bank.md
├── sources.md
├── rejected-claims.md
├── contradictions.md
├── seo-package.md
├── voice-fingerprint.md
└── audit-trail.md
```

---

## 🌐 Compatible Platforms

- ✅ Claude.ai (Project Instructions / Uploaded Skill)
- ✅ Claude Code (CLI)
- ✅ Claude API (system prompt)
- ✅ Claude Desktop App
- ✅ Other agents that read SKILL.md frontmatter (Cursor, Codex, OpenClaw, Continue.dev, etc.)

---

## 🤝 Contributing

PRs welcome. See [CONTRIBUTING.md](./CONTRIBUTING.md) for the contribution guidelines.

Some areas that would benefit from contributions:
- Additional AI-tell patterns (we're at 24, the ecosystem keeps finding more)
- Phrase ban list extensions in other languages (currently English-focused)
- Industry-specific source authority tiers (legal, medical, academic)
- Workflow examples in the `examples/` folder
- Translations of `SKILL.md` for non-English usage

---

## 📚 Sources & Inspiration (full credit)

This skill is a **synthesis**, not a from-scratch invention. It is built on ideas pioneered by these public projects. Credit where due:

### Foundational base
- **[ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills/tree/master/content-research-writer)** — `content-research-writer` (the v1.0 ancestor)

### Anti-hallucination & verification
- **[Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills)** — integrity_verification_agent v2.0, Anti-Leakage Protocol
- **[assafkip/research-mode](https://github.com/assafkip/research-mode)** — citation toggle for Claude Code
- **[instantX-research/anthropic-anti-hallucinate-skills](https://github.com/instantX-research/anthropic-anti-hallucinate-skills)** — "I don't know" protocol, confidence calibration
- **[a-ariff/ariff-claude-plugins](https://github.com/a-ariff/ariff-claude-plugins)** — 12-plugin Anti-Hallucination Suite

### Deep research engines
- **[199-biotechnologies/claude-deep-research-skill](https://github.com/199-biotechnologies/claude-deep-research-skill)** — 8-phase pipeline, source credibility scoring, CiteGuard, multi-persona red team
- **[ravmike/deep-research-skill](https://github.com/ravmike/deep-research-skill)** — 8.5-phase pipeline, First-Finish Search, parallel execution

### AI-pattern elimination & humanization
- **[blader/humanizer](https://github.com/blader/humanizer)** — 24+ AI pattern detection, voice calibration v2.4
- **[conorbronsdon/avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing)** — 21 pattern categories, 43-entry replacement table
- **[Will Francis — How to Stop Claude Writing Like an AI](https://willfrancis.com/how-to-stop-claude-writing-like-an-ai/)** — banned vocabulary research
- **[The AI Corner — 47 Banned Phrases](https://www.the-ai-corner.com/p/ai-content-creation-claude-chatgpt-guide)** — phrase ban methodology
- **[skills.rest — writing-anti-ai](https://skills.rest/skill/writing-anti-ai)** — bilingual humanizer

### SEO / GEO / AEO
- **[aaron-he-zhu/seo-geo-claude-skills](https://github.com/aaron-he-zhu/seo-geo-claude-skills)** — CORE-EEAT 80-item, CITE 40-item frameworks
- **[AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo)** — 19 sub-skills, INP/Core Web Vitals, GEO, cultural profiles
- **[199-biotechnologies/claude-skill-seo-geo-optimizer](https://github.com/199-biotechnologies/claude-skill-seo-geo-optimizer)** — GEO/AEO scoring, schema generation
- **[SNLabat/SEO-GEO-AEO-Skill](https://github.com/SNLabat/SEO-GEO-AEO-Skill)** — combined SEO/GEO/AEO audits
- **[Claude SEO Skill (Alex Labat)](https://www.claudeseoskill.com/)** — commercial SEO/GEO/AEO product
- **[claude-seo.md](https://claude-seo.md/)** — free AI SEO audit reference
- **[Team4 Agency — Claude Skills for SaaS SEO](https://www.team4.agency/post/claude-skills-for-saas-seo)** — proprietary frameworks pattern

### Atomic verification methodology
- **[Ralphable — Atomic Skills & Pass/Fail Criteria](https://ralphable.com/blog/claude-code-hallucination-problem-atomic-skills-reliable-output)** — hallucination cascade prevention

### Awesome-skill catalogs
- **[ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills)**
- **[travisvn/awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills)**
- **[BehiSecc/awesome-claude-skills](https://github.com/BehiSecc/awesome-claude-skills)**
- **[sickn33/antigravity-awesome-skills](https://github.com/sickn33/antigravity-awesome-skills)** — 1,400+ skills index
- **[Awesome Claude Visual Directory](https://awesomeclaude.ai/awesome-claude-skills)**
- **[karozi gist](https://gist.github.com/karozi/902558b7952d9b0e14cd7d9326245624)** — 100+ skill catalog

### Source-hierarchy methodology (academic)
- **[Hierarchy of Sources — Card Catalog](https://cardcatalogforlife.substack.com/p/the-hierarchy-of-sources-a-cheat)**
- **[Ohio State — Choosing & Using Sources](https://ohiostate.pressbooks.pub/choosingsources/chapter/primary-secondary-tertiary-sources/)**
- **[USC Research Guides — Tertiary Sources](https://libguides.usc.edu/writingguide/tiertiarysources)**

### Official Claude Skills documentation
- **[code.claude.com/docs/en/skills](https://code.claude.com/docs/en/skills)** — skill spec, frontmatter, progressive disclosure architecture

---

## 📜 License

MIT — fork it, change it, ship it. Attribution appreciated but not required. See [LICENSE](./LICENSE).

---

## ⭐ Star History

If this skill helps your writing, drop a star — it helps others find it.

---

## 🔖 Tags

`claude` · `claude-skills` · `claude-code` · `anthropic` · `ai-writing` · `anti-hallucination` · `content-research` · `fact-verification` · `seo` · `geo` · `aeo` · `prompt-engineering` · `ai-content` · `research-protocol`

---

*Built by [Deepak](https://github.com/Deepak-Sir) — synthesizing the strongest ideas from every public Claude content, research, and anti-hallucination skill on the internet, hardened into one protocol that earns the "god mode" label.*

> **Honesty over helpfulness. Sources over assertions. Verification over vibes.**
