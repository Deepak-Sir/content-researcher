# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [3.0.0] — 2026-04-30

### Added
- **4 research modes** — Quick / Standard / Deep / UltraDeep with auto-upgrade rules for sensitive topics (health, finance, law, public policy, named individuals).
- **Source Tier Ledger** — 7 tiers with 0–100 credibility scoring and score modifiers (recency, byline, primary-data link).
- **Atomic Claim Bank** — every claim is its own pass/fail gate, with VERIFIED / CONDITIONAL / REJECTED statuses.
- **CiteGuard verification** — URL resolution, DOI checks, author traceability, claim-to-source matching, fabricated citation detection.
- **Voice fingerprinting** — extracts sentence rhythm, vocabulary lean, signature moves, and word preferences from a user-provided sample.
- **24-pattern AI-tell audit** — running pass during drafting (em-dash overuse, signposting, throat-clearing, fragmented headers, etc.).
- **47-phrase ban list** — auto-enforced banned vocabulary unless user explicitly approves.
- **Multi-persona red-team review** — Skeptical Practitioner, Adversarial Reviewer, and Implementation Engineer attack the draft (DEEP/ULTRADEEP modes).
- **Audience-calibrated source authority** — different audiences require different minimum source tiers.
- **CORE-EEAT + GEO/AEO integration** — content optimized for citation by ChatGPT, Perplexity, Google AI Overviews, Bing Copilot.
- **Knowledge isolation directive** — session research takes priority over Claude's parametric memory.
- **Contradiction surfacing** — when sources disagree, both sides are presented to the user, never silently picked.
- **"I don't know" honesty protocol** — verification > fluency.
- **Cross-session memory tiers** (HOT/WARM/COLD) — for content series and pillar+cluster strategies.
- **Slash commands** — `/research`, `/research-deep`, `/research-ultra`, `/voice`, `/claimcheck`, `/audit`, `/humanize`, `/seo`, `/redteam`, `/sources`, `/rejected`, `/contradictions`, `/brief`, `/write`.
- **Full delivery package** — article + brief + claim bank + sources + rejected list + SEO bundle + audit trail.
- **GitHub repo structure** — README, LICENSE, CONTRIBUTING, CHANGELOG, examples, issue templates.

### Changed
- Complete rewrite from v1.0 — kept the Claim Bank and Research Brief checkpoint; rebuilt everything else.
- Phase count expanded from 6 to 9 phases.
- Verification rules tightened: statistics > 5 years rejected unless foundational; statistics with no traceable origin auto-rejected; circular citations detected and rejected.

### Fixed
- Slash commands in v1.0 were aspirational (didn't actually work). v3.0 commands are documented as prompt conventions and tested with Claude.
- Source authority was vague ("high/med/low"). Now numerical (0–100) with explicit tier definitions.
- v1.0 had no audience calibration. v3.0 enforces minimum source tier per audience type.
- v1.0 had no SEO/GEO integration. v3.0 has it baked into Phase 1.
- v1.0 had no voice matching. v3.0 has voice fingerprinting from samples.

---

## [1.0.0] — Original release

### Added
- 6-phase content research protocol.
- Claim Bank concept (every claim verified before drafting).
- Research Brief checkpoint (user approves angle/structure before writing).
- Anti-hallucination pledge.
- Post-writing verification checklist.
- Reference to ComposioHQ/awesome-claude-skills and Imbad0202/academic-research-skills.

---

[3.0.0]: https://github.com/Deepak-Sir/content-researcher/releases/tag/v3.0.0
[1.0.0]: https://github.com/ComposioHQ/awesome-claude-skills/tree/master/content-research-writer
