# Example: End-to-End Workflow

This is an anonymized example showing how the skill behaves on a real request from start to finish. Use this to understand what to expect when you run it.

---

## The Prompt (what you say)

> Write me a 1200-word blog post on whether AI coding assistants actually save senior engineers time. Audience is general developers. Conversational tone. Standard mode is fine. Here's a sample of my writing:
>
> *"I've been writing software for fifteen years. The honest truth about most productivity tools is that they help you go faster on the easy parts and slow you down on the hard parts. The hard parts are where the time goes. So 'I shipped my CRUD app in two hours with this AI' is not the flex people think it is."*

---

## What Claude does (in order)

### Phase 0 — Intake & Voice Calibration

Claude confirms the brief and locks the voice fingerprint:

```markdown
## Voice Fingerprint (locked from sample)
- Avg sentence length: ~14 words
- Sentence variation: high (mixes 5-word fragments with 25-word sentences)
- Paragraph length: short-to-medium
- Reading level: Flesch grade 8
- Vocabulary lean: plain, occasionally pointed
- Contractions: yes (consistently)
- First-person frequency: high
- Em-dash habit: 0 in sample
- Signature moves:
  - Direct opinion delivery ("the honest truth", "is not the flex")
  - Self-positioning by experience ("I've been writing software for fifteen years")
  - Contrarian framing
  - Ends paragraphs on a strong claim, not a wrap-up
- Distinctive words: "honest truth", "go faster", "the flex"
- Words to avoid (gaps): no jargon, no hedging language, no "leverage"/"enable"/"empower"
```

### Phase 1 — Topic Intelligence

Claude searches for top-5 ranking pieces, scores them, finds the gap:

```markdown
## Competitor Content Analysis

| URL                                     | Date    | Words | Depth | Authority | Angle                               | Gap                          |
|-----------------------------------------|---------|-------|-------|-----------|-------------------------------------|------------------------------|
| stackoverflow.blog/...                  | 2024-08 | 1800  | 7/10  | High      | Survey data + cautious optimism     | No senior-vs-junior split    |
| github.blog/...                         | 2024-06 | 1400  | 8/10  | High      | Internal Copilot productivity study | Self-interested              |
| martinfowler.com/...                    | 2024-11 | 2400  | 9/10  | Very High | "Memo" essay on AI assist limits    | Already excellent; we differ on focus |
| dev.to/...                              | 2024-09 | 900   | 4/10  | Medium    | Personal anecdote                   | n=1                          |
| medium.com/... (no byline)              | 2025-01 | 1100  | 3/10  | Low       | Generic listicle                    | Disqualified (no author)     |

### Coverage Heatmap
- ✅ Well-covered: junior developer productivity, code completion speed
- ⚠️ Partially covered: cognitive load, review burden
- 🔥 Not covered: SENIORITY-DEPENDENT productivity gap — most pieces treat
  "developers" as one bucket. Our differentiator: data-backed senior-specific take.
- ❌ Mis-covered: time savings claims (most pieces don't trace methodology)
```

### Phase 2 — Atomic Claim Bank (excerpt)

```markdown
### CLAIM-001
- **Intended assertion**: GitHub's 2024 study found Copilot users completed
  tasks 55% faster.
- **Search query**: "GitHub Copilot productivity study 2024 methodology"
- **Source found**: GitHub Blog, "Research: quantifying GitHub Copilot's
  impact on developer productivity," dated 2022-09 (NOT 2024)
- **Tier**: T2 (Authoritative Secondary, score modifier −5 for self-interest)
- **Credibility score**: 65/100
- **Original source traced?**: Partial — published as a working paper but
  not peer-reviewed
- **Match between claim and source**: PARTIAL — the 55% figure is real but
  measured task COMPLETION TIME on a CONTRIVED HTTP server task with
  randomized assignment. Doesn't generalize to "real work."
- **PASS/FAIL**: ⚠️ CONDITIONAL
- **Use in article?**: YES-WITH-CAVEAT
- **Required hedging**: "On a contrived benchmark task, GitHub's own 2022
  study found Copilot users finished 55% faster — but that's a synthetic
  workload, not real engineering work."

### CLAIM-002
- **Intended assertion**: Senior engineers spend 70%+ of their time on
  things AI can't help with (debugging, design, review).
- **Search query**: "developer time allocation senior debugging design"
- **Source found**: COULDN'T FIND a verified study with this exact split.
  Closest: Stack Overflow Developer Survey 2024 (writing code = 23% of
  time, reading/reviewing = 18%, debugging = 21%, meetings/planning = 17%)
- **PASS/FAIL**: ❌ REJECTED (claim too specific, can't be supported)
- **Replacement**: Use the actual SO Survey numbers, attribute, and let
  the reader do the math.

### CLAIM-003
- **Intended assertion**: A 2024 METR study on experienced open-source
  developers found AI tools made them 19% SLOWER, despite the developers
  feeling 20% faster.
- **Search query**: "METR study AI developer productivity slower 2024"
- **Source found**: METR (Model Evaluation & Threat Research), "Measuring
  the impact of AI on experienced open-source developer productivity"
- **Tier**: T1 (independent research org, original empirical data, n=16
  experienced developers, randomized within-subject design)
- **Credibility score**: 88/100
- **PASS/FAIL**: ✅ VERIFIED — this is the strongest claim in the piece
  and the angle the article will lead with.
```

### Phase 3 — Research Brief (delivered for your approval)

```markdown
# Research Brief: AI Coding Assistants and Senior Engineer Productivity

**Mode**: Standard
**Sources**: 7 verified, 2 conditional, 4 rejected

## Thesis (one sentence)
The narrative that AI coding assistants make all developers faster collapses
when you look at experienced engineers — and the only randomized study
that's been done on senior open-source devs found they were slower, not
faster.

## Differentiator
Most pieces treat "developers" as one bucket. We split senior from junior
and lead with the METR study almost no one has cited.

## Structure (proposed)
1. **Open with the perception/reality gap** — the METR finding (developers
   felt 20% faster, were 19% slower) is the hook.
2. **Why juniors get genuine speedups** — Copilot study, with caveats on
   methodology.
3. **Why the speedup curve flattens (or reverses) for seniors** — what
   senior work actually looks like, using SO Survey time-allocation data.
4. **The hidden taxes** — review burden, code-quality drift, debugging
   time when you don't deeply understand AI-generated code.
5. **What actually helps senior engineers** — narrow tools, deep context,
   spec-driven generation.
6. **Closer** — the productivity question is the wrong question. Better
   question: where does AI shorten the loop, where does it lengthen it?

## Three hook options
- **A (data-led)**: "Sixteen senior open-source developers were given AI
  coding tools and timed against themselves. They felt 20% faster. They
  were 19% slower."
- **B (story-led)**: "I watched a friend with twenty years of experience
  use Cursor for the first time last month..."
- **C (contrarian)**: "Every productivity study on AI coding assistants
  has the same flaw: they measure the easy parts."

## Three title options
1. "AI Made Senior Engineers 19% Slower. They Thought It Made Them Faster."
2. "The Coding Assistant Productivity Question Has the Wrong Answer Because It's the Wrong Question"
3. "What AI Actually Does for Senior Engineers (Hint: It's Not Time Savings)" [SEO variant]

## Confidence: HIGH on the central METR finding. MEDIUM on the
GitHub/Copilot 55% number (real but methodologically narrow). LOW on
specific time-allocation percentages — using SO Survey directly with
attribution, not derived ratios.

[full source list, claim bank, rejected claims included]
```

**You approve. Claude proceeds.**

### Phase 4 — Drafting

The draft uses only verified facts, the voice fingerprint is enforced, and the 47-phrase ban list is active. Sample paragraph:

> *"Sixteen senior open-source developers were given AI coding tools and timed against themselves on real work. They felt 20% faster. They were 19% slower. That's the METR study, and it's the most uncomfortable data point in the AI-productivity conversation, because it doesn't say AI is bad — it says AI is sneaky. The gap between perceived speedup and actual slowdown is the whole story."*

(Notice: short sentences, contraction usage, direct opinion, no em-dashes, no banned phrases, voice fingerprint preserved.)

### Phase 5 — Self-Critique

Claude scores the draft:
- Factual Integrity: 9/10
- Source Quality: 8/10
- Structural Quality: 8/10
- Voice Match: 9/10
- Pattern Hygiene: 9/10
- SEO/GEO: 6/10 (could add a stronger direct-answer block — Claude flags this and adds one)
- Confidence Calibration: 9/10
- **Total: 58/70 — passes threshold, proceeds to delivery**

### Phase 7 — Final Verification

All checklist boxes confirmed. CiteGuard pass: all URLs resolve, no fabricated sources.

### Phase 8 — Delivery Package

Claude delivers:
- `final.md` — the 1200-word post
- `research-brief.md` — the approved brief
- `claim-bank.md` — all verified, conditional, and rejected claims
- `sources.md` — 7-source bibliography with tiers and scores
- `rejected-claims.md` — the 4 cuts and why
- `seo-package.md` — meta description, schema markup, FAQ block, primary keyword placement audit
- `voice-fingerprint.md` — the locked style guide
- `audit-trail.md` — Phase-5 self-critique scores

Plus a transparency summary in chat:
> "Standard mode. 7 verified sources, 2 conditional with hedging, 4 rejected. Confidence HIGH on the central thesis. Want me to also do an UltraDeep pass with red-team review before you publish?"

---

## What this example demonstrates

- The skill **rejected a real claim** (CLAIM-002) rather than fabricating numbers to support it
- It **caught a date error** (the GitHub study was 2022, not 2024)
- It **flagged a methodology issue** (synthetic workload, not real work) and forced hedging
- It **found and led with** a study most generic AI-content pieces miss (METR)
- It **preserved the user's voice** rather than producing generic AI prose
- It **separated what's known from what's claimed**

That's the difference between "Claude wrote me a researched-sounding article" and "Claude actually researched this article."
