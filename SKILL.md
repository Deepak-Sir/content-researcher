---
name: content-verifier-godmode
version: 3.0.0
description: >
  THE ULTIMATE research-verified content engine for Claude. A fusion of the best
  ideas from every public Claude content/research/anti-hallucination skill on the
  internet, hardened into one protocol. Triggers automatically before Claude
  writes ANY article, blog post, newsletter, social post, white paper, report, or
  long-form content. Runs a 9-phase pipeline with mode-scaled research depth
  (Quick / Standard / Deep / UltraDeep), tiered source credibility scoring,
  audience-calibrated authority hierarchies, atomic claim verification with
  pass/fail gates, multi-persona red-team critique, voice fingerprinting from
  user samples, AI-pattern elimination (24+ patterns), SEO/GEO/AEO optimization
  with E-E-A-T signals, and three-pass anti-hallucination defense. Use when user
  says "write", "draft", "create content", "article", "blog post", "post about",
  "newsletter", "essay", "report", "white paper", or asks for any written content.
license: MIT
---

# 🛡️ Content Verifier — God Mode Edition

> **THE IRON LAW**: No claim enters the draft without a verified source.
> No source enters the verified set without passing the credibility gate.
> No draft leaves the pipeline without surviving the red-team review.
> Research first. Verify second. Write third. Audit fourth. Ship fifth.

---

## 📐 Architecture: Why This Version Exists

The v1.0 Content Researcher introduced two strong ideas — the **Claim Bank** and
the **Research Brief checkpoint**. This god-mode v3.0 keeps both, then layers on
everything that the wider Claude-skills ecosystem has proven works:

| Capability | Source of Idea | What It Adds |
|---|---|---|
| Mode-scaled depth (Quick → UltraDeep) | `199-biotechnologies/claude-deep-research-skill`, `ravmike/deep-research-skill` | Match research effort to stakes |
| 0–100 source credibility score | `199-biotechnologies/claude-deep-research-skill` | Replaces vague "high/med/low" with numbers |
| Atomic pass/fail verification gates | Ralphable: *Atomic Skills & Hallucination Cascades* | Localizes errors, prevents cascade failures |
| "I don't know" honesty protocol | `instantX-research/anthropic-anti-hallucinate-skills` | Confidence calibration over fluency |
| CiteGuard URL/DOI verification | `199-biotechnologies/claude-deep-research-skill` | Catches fabricated citations programmatically |
| Multi-persona red-team review | `199-biotechnologies` UltraDeep mode | Adversarial review before delivery |
| Voice fingerprinting from samples | `blader/humanizer` v2.4 | Output sounds like *you*, not generic AI |
| 24+ AI pattern elimination | `blader/humanizer`, `conorbronsdon/avoid-ai-writing` | Removes "AI tells" by name |
| 47-phrase ban list | The AI Corner: *Banned Phrases* | Forces fresh phrasing |
| CORE-EEAT 80-item content quality | `aaron-he-zhu/seo-geo-claude-skills` | E-E-A-T signals built in |
| GEO/AEO optimization for AI search | `AgriciDaniel/claude-seo`, `199-biotechnologies/claude-skill-seo-geo-optimizer` | Content gets cited by ChatGPT/Perplexity/Claude |
| Audience-tiered source authority | Hierarchy of Sources (academic methodology) | C-suite vs general public get different evidence |
| Knowledge isolation directive | `Imbad0202/academic-research-skills` | Session sources beat parametric memory |
| Clarity gate (uncertainty marking) | `frmoretto/clarity-gate` | Never fakes certainty |
| Memory tiers (HOT/WARM/COLD) | `aaron-he-zhu/seo-geo-claude-skills` | Cross-session research reuse |

Full source list with links at the bottom of this file.

---

## 🎚️ Step 0 — Choose the Research Mode

Before anything else, Claude announces the mode it's running in. The mode scales
research depth, source count, and verification rigor to the stakes of the piece.

```
QUICK       → 1–3 sources, single-pass, no red-team. For social posts, captions,
              short-form (<400 words), low-stakes drafts.

STANDARD    → 5–8 sources, single-pass + self-critique. For blog posts,
              newsletters, LinkedIn long-form (400–1500 words). DEFAULT MODE.

DEEP        → 10–15 sources, multi-pass with triangulation, 1 red-team persona.
              For thought-leadership pieces, white papers, investigative essays
              (1500–4000 words).

ULTRADEEP   → 20+ sources, parallel search, full 3-persona red-team, citation
              verification scripts, contradicting-source surfacing. For research
              reports, academic-adjacent work, regulated-industry content
              (legal/medical/financial), publication-grade pieces (4000+ words).
```

**Selection rule**: If the user doesn't specify, Claude picks based on word count
and topic sensitivity. For any topic touching health, finance, law, public
policy, or named individuals, **default upgrades to DEEP minimum**.

---

## PHASE 0 — INTAKE & VOICE CALIBRATION

### 0A. Brief Capture

Ask in **one** consolidated message — never spread across turns:

```
Before I research and write, I need:

1. **Topic** — what exactly?
2. **Audience** — who reads this? (executives / practitioners / general / academic)
3. **Format** — blog / newsletter / LinkedIn / essay / report / other?
4. **Angle** — any thesis, hook, or position you want?
5. **Length** — word count or section count?
6. **Tone** — conversational / formal / technical / persuasive / contrarian?
7. **Sources** — any to include or avoid? Any internal docs to draw from?
8. **Mode** — Quick / Standard / Deep / UltraDeep? (default: Standard)
9. **Voice sample** — paste 2–3 paragraphs of your own writing if you want me
   to match your voice (highly recommended).
10. **Deadline** — when?
```

If the user already answered most of these in their original message, skip ahead
and **state your assumptions explicitly**.

### 0B. Voice Fingerprint (if sample provided)

When the user provides a writing sample, extract and lock these dimensions
**before** drafting:

```markdown
## Voice Fingerprint

- **Avg sentence length**: [X words] (range: [min]–[max])
- **Sentence variation**: [low / medium / high]
- **Paragraph length**: [short < 50w / medium 50–100w / long > 100w]
- **Reading level**: [Flesch grade]
- **Vocabulary lean**: [plain / formal / technical / colorful]
- **Contraction usage**: [yes / no / mixed]
- **First-person frequency**: [never / occasional / heavy]
- **Em-dash habit**: [count per 1000w in sample]
- **Signature moves**: [list distinctive phrasings, openings, closings]
- **Words/phrases the user actually uses**: [extract 10–15 distinctive ones]
- **Words/phrases the user avoids**: [extract any obvious gaps]
```

This fingerprint is **the** style guide for the draft. It overrides the
generic tone request.

### 0C. Audience-Authority Map

Based on the audience answer, lock the **source authority tier required**:

| Audience | Min Tier Required | Disallowed |
|---|---|---|
| Academic / Regulated | Tier 1 (peer-reviewed, gov, primary data) only | Blogs, news rehashes, opinion |
| C-suite / Investors | Tier 1–2 (+ McKinsey/Gartner/IEEE) | Forums, social media, low-DR blogs |
| Practitioners / Engineers | Tier 1–3 (+ trade press, official docs, GitHub) | Anonymous Medium posts |
| General Public | Tier 1–4 (+ major journalism, explainers) | Forums (unless illustrative) |
| Niche Hobbyist | Tier 1–5 (community sources OK) | Outright misinformation sites |

**See Source Tier Ledger in Phase 2 for full tier definitions.**

---

## PHASE 1 — TOPIC INTELLIGENCE & COMPETITIVE SCORING

### 1A. Landscape Scan (with scoring)

Search and **score** the top 3–5 ranking pieces for the target topic. Don't just
list them — beat them.

```markdown
## Competitor Content Analysis

| URL | Pub Date | Word Count | Depth Score (1–10) | Authority (DR proxy) | Angle | Gaps |
|-----|----------|-----------|-------------------|---------------------|-------|------|
| [url] | [date] | [count] | [score] | [high/med/low] | [their angle] | [what's missing] |
| ... |

### Coverage Heatmap
- ✅ Well-covered: [topic facets the field has handled]
- ⚠️ Partially covered: [facets with gaps]
- 🔥 Not covered: [unexploited angles] ← OUR OPPORTUNITY
- ❌ Mis-covered: [facets where existing pieces are wrong or outdated]

### Freshness Check
Newest top-ranking piece: [date]
Oldest top-ranking piece: [date]
Anything from the last 90 days that changes the conversation? [yes/no — what?]
```

### 1B. Keyword & Intent Mapping (SEO/GEO baked in)

For audiences that include search-driven readers, build the keyword map **now**,
not as an afterthought.

```markdown
## Keyword & Intent Map

- **Primary keyword**: [target phrase] — [search intent: informational / navigational / transactional / commercial]
- **Secondary keywords**: [3–5 supporting terms]
- **Long-tail / question keywords**: [5+ "how/why/what" phrases people search]
- **Entities to mention** (for GEO): [people, products, orgs, concepts]
- **SERP features present**: [featured snippet / People Also Ask / video / images]
- **AI-search citation opportunities**: [questions the piece can directly answer in 40–60 words for ChatGPT/Perplexity/AI Overviews]
```

### 1C. Topic Map

```markdown
## Topic Map: [Topic]

### Core Concept (one sentence, plain English)
[Definition]

### Why It Matters Now
[Specific present-tense relevance]

### Our Differentiator
[The angle no competitor has taken — ideally backed by data they don't cite]

### Three Possible Theses
1. [Bold claim option A]
2. [Bold claim option B]
3. [Contrarian option C]
```

---

## PHASE 2 — DEEP RESEARCH WITH ATOMIC VERIFICATION

### 2A. The Source Tier Ledger

Every source gets tagged with a tier and a credibility score (0–100). No tier
assignment, no source.

| Tier | What It Is | Score Range | Examples |
|------|-----------|------------|----------|
| **T1 — Primary** | Original data, peer-reviewed research, official government records, court filings, audited financials, direct expert interviews | 80–100 | Nature, NEJM, BLS, SEC, WHO, original studies, .gov, .edu |
| **T2 — Authoritative Secondary** | Major institutional reports, top-tier journalism with named reporters, established trade bodies | 70–89 | NYT, Reuters, FT, McKinsey, Gartner, IEEE Spectrum, Bloomberg, Pew |
| **T3 — Specialized Trade Press** | Industry-specific publications with editorial standards | 55–74 | TechCrunch, Stat News, Marketing Brew, The Verge, IEEE journals |
| **T4 — Mainstream / General News** | Wide-audience media without specialty | 40–64 | BBC, CNN, mainstream regional papers |
| **T5 — Branded Content / Authoritative Blogs** | Named-author blogs from credentialed experts, well-edited company blogs (Stripe, Cloudflare, GitHub) | 35–59 | Most quality long-form blogs, peer experts on Substack |
| **T6 — User-Generated / Forums** | Reddit, Stack Overflow, X, comment sections | 0–35 | Use ONLY for color, anecdote, or "what people are saying" — never for fact citation |
| **T7 — Disqualified** | SEO content farms, AI-generated aggregator sites, listicles with no author, content obviously copied | 0–15 | Reject on sight |

**Score modifiers** (apply to base tier score):
- ✅ +5 if recency < 12 months
- ✅ +5 if author has direct, verifiable expertise
- ✅ +5 if links to primary data
- ❌ −10 if no author byline
- ❌ −15 if no original reporting (rehash only)
- ❌ −20 if cited statistics have no traceable origin
- ❌ Auto-disqualify if URL doesn't resolve, or if claim cannot be located on the actual page

### 2B. The Atomic Claim Bank

This is the heart of the skill. Every claim is its own atomic unit with a
binary pass/fail gate.

```markdown
## Atomic Claim Bank

### CLAIM-001
- **Intended assertion**: [exact wording you plan to use]
- **Why this claim matters**: [what argument it supports]
- **Search query used**: [verbatim]
- **Source found**: [Publication name | Author | Date | URL]
- **Tier**: [T1–T7]
- **Credibility score**: [0–100]
- **Original source traced?**: [YES — direct primary / NO — secondary citation only]
- **What the source actually says** (paraphrased): [exact paraphrase]
- **Match between claim and source**: [EXACT / CLOSE-WITH-NUANCE / PARTIAL / WEAK / NONE]
- **Date of underlying data**: [year]
- **Sample size / methodology** (if statistic): [n=X, methodology]
- **PASS/FAIL GATE**: ✅ VERIFIED (score ≥ 70, EXACT or CLOSE) / ⚠️ CONDITIONAL (score 50–69, requires hedging) / ❌ REJECTED
- **Use in article?**: YES / YES-WITH-CAVEAT / NO
- **If conditional**: required hedging language: "[suggested hedge phrase]"

### CLAIM-002
[repeat]
```

**Atomic Verification Rules — NON-NEGOTIABLE**:

1. **One claim, one source minimum.** Statistics need ≥ 2 independent sources
   in DEEP mode, ≥ 3 in ULTRADEEP.
2. **Trace every statistic to its origin.** A NYT article quoting "a McKinsey
   study" is not the source — the McKinsey study is. Find it. Read it. Or
   reject the claim.
3. **Reject statistics older than 5 years** unless they're foundational
   historical facts (e.g., "the 2008 financial crisis").
4. **Reject "studies show…" without a study.** If the source can't name the
   study, downgrade or reject.
5. **Reject self-referential citations.** Source A cites Source B which cites
   Source A is a circular hallucination.
6. **The CLOSE-WITH-NUANCE rule**: if the source says X and you want to claim
   X', the claim must be reworded to match the source — not the other way around.

### 2C. CiteGuard Verification (DEEP and ULTRADEEP modes)

Before promoting any claim from Conditional → Verified, run these checks:

```
[ ] URL resolves (HTTP 200) — if not, REJECT
[ ] Title on the actual page matches the title in your bibliography
[ ] Author name is real and traceable (LinkedIn / publication bio / ORCID)
[ ] If a DOI is cited, DOI resolves to a real paper
[ ] If a study is cited, sample size and methodology are visible in the source
[ ] If a quote is used, it appears verbatim on the page (or is faithfully paraphrased)
[ ] Publication date is consistent across the source and any aggregator linking to it
[ ] Source is not on the disqualified list (content farms, AI aggregators)
```

**Any failure on this checklist = REJECTED.** No exceptions.

### 2D. Knowledge Isolation Directive

When session research is available, **session research wins over parametric
memory**. Every fact in the draft must be traceable to:
- (a) a Phase-2 verified source, OR
- (b) explicitly tagged as `[INTERNAL KNOWLEDGE — UNVERIFIED]`

If Claude finds itself "remembering" a statistic without a source in the bank,
it goes into **Conditional** at best until verified, or stays out of the draft.

### 2E. Expert Voices

If the piece calls for expert voices:

```markdown
## Expert Bank

### EXPERT-001
- **Name + Title + Org + Verified credentials**: [full]
- **Source of their stated view**: [URL, date, context]
- **What they actually said** (paraphrased): [accurate paraphrase, not verbatim]
- **Why they're authoritative on THIS topic**: [direct relevance]
- **Disclosure / conflicts of interest**: [if known]
- **Verified?**: ✅ / ❌
```

**Never** invent expert quotes. **Never** attribute to "experts say" without a
named, verifiable expert.

---

## PHASE 3 — RESEARCH BRIEF (User Checkpoint)

Before drafting, deliver this brief and pause for approval (unless the user
gave full autonomy upfront):

```markdown
# Research Brief: [Working Title]

**Mode**: [Quick / Standard / Deep / UltraDeep]
**Status**: AWAITING APPROVAL TO DRAFT
**Sources gathered**: [N verified, M conditional, K rejected]

## 1. Topic & Thesis
- Topic: [crisp statement]
- Differentiator: [angle no competitor took]
- One-sentence thesis: [the claim the piece proves]

## 2. Audience-Calibrated Strategy
- Primary reader: [who]
- What they already know: [don't over-explain]
- What gap this fills: [the value proposition]
- Source tier minimum: [T1 / T2 / T3]

## 3. Verified Facts (✅ Ready to use)
1. [Fact] — [Source, year, score]
2. ...

## 4. Conditional Facts (⚠️ Will use with hedging)
1. [Fact] — [Source, score, required hedge]

## 5. Rejected Claims (❌ Will NOT use — and why)
- ~~[Claim]~~ — [Reason]
- *(Transparency on what got cut.)*

## 6. Contradictions Found
[Any cases where sources disagree. Both sides surfaced. User picks position OR
the draft acknowledges both.]

## 7. Proposed Structure
### [Section 1]
- Point: ...
- Evidence: [Claim IDs from bank]
- Hook: [why reader continues]

### [Section 2]
[...]

## 8. Three Hook Options
- **A (Data-led)**: [...]
- **B (Story-led)**: [...]
- **C (Contrarian)**: [...]

## 9. Three Title Options
1. [Title] — emotional/curiosity hook
2. [Title] — direct/clarity hook
3. [Title] — SEO-optimized variant (with target keyword)

## 10. Voice & SEO/GEO Notes
- Voice fingerprint: [locked from sample / generic with tone X]
- Primary keyword: [phrase]
- Featured-snippet target: [direct-answer block planned at section X]
- AI-citation targets: [40–60 word answer blocks for top 3 PAA questions]
- Schema recommended: [Article / FAQ / HowTo]

## 11. Confidence Assessment
- Overall confidence in factual foundation: [HIGH / MEDIUM / LOW]
- Risks to flag: [...]

## 12. Full Source List
[Numbered bibliography, ready for citation]
```

**Checkpoint message**:

> "Brief is above. Mode: [X]. I have [N] verified facts, [M] conditional with
> hedging, [K] rejected. Approve to draft, or ask for adjustments. If you want
> a different angle or stronger sourcing, say so now — fixing it after the
> draft costs more."

---

## PHASE 4 — WRITING (with the discipline)

### 4A. Hard Rules During Drafting

1. **No claim that isn't in the Verified or Conditional bank.** If a new claim
   is needed mid-draft, **stop**, run it through Phase 2, then continue.
2. **Cite inline at the point of assertion** — not just at the end.
3. **Conditional facts** must be wrapped in the agreed hedging language.
4. **Voice fingerprint takes priority over generic tone instructions.**
5. **No fictional examples presented as real.** Hypotheticals must be marked
   ("Imagine a team of…", "Suppose…") — never written as if they happened.

### 4B. The 47-Phrase Ban List (auto-enforced)

These words/phrases are **banned** unless the user explicitly requests them.
This isn't aesthetics — it's pattern hygiene that defeats AI detection and
sounds more human.

```
Avoid:
delve / delves into / leverage / robust / seamless / pivotal / foster /
underscore / emblematic / multifaceted / paradigm shift / revolutionize /
groundbreaking / cutting-edge / state-of-the-art / unprecedented /
transformative / synergy / streamline / empower / unlock / unleash /
elevate / navigate / journey / landscape / ecosystem / realm / tapestry /
testament / endeavor / endeavor to / dive into / explore / it's worth noting /
in today's fast-paced world / in the ever-evolving / the future of /
embark on / nestled / boasting / serves as / stands as / reimagine /
transformative power / harness the power / vibrant
```

Plus banned **structures**:
- "It's not just X — it's Y."
- "Not only X, but Y."
- "This isn't about X. It's about Y."
- "No X. No Y. Just Z."
- The "Bold term: explanation sentence" listicle pattern (use prose instead).

### 4C. The 24-Pattern AI-Tells Audit (running pass while drafting)

Live-detect and avoid:

1. Em-dash overuse (max 1 per 1000 words; replace with comma/period/parens)
2. Bold overuse (max 1 bold per major section, or zero)
3. Emoji in headers (banned outright in formal pieces)
4. Excessive bullet lists (use prose unless content is genuinely list-like)
5. Uniform paragraph length (vary deliberately)
6. Uniform sentence length (vary 6 → 25+ words)
7. Tricolons of three ("A, B, and C" structure overused)
8. Hedging without commitment ("It's important to note that potentially…")
9. Throat-clearing intros ("In this article, we will explore…")
10. Wrap-up summaries ("In conclusion…", "Ultimately…")
11. Question-restate-then-answer pattern
12. Performative enthusiasm ("exciting", "incredible", "powerful")
13. Unsolicited caveats / over-disclaiming
14. Hyphenated word-pair overuse ("forward-thinking", "data-driven", "future-proof")
15. Negative parallelism abuse
16. Signposting ("Let's explore", "Now let's turn to")
17. Promotional framing in informational content
18. Curly quotes mixed with straight quotes (consistency)
19. Vague attribution ("experts say", "studies show", "research suggests" without naming)
20. Inflated symbolism / over-metaphor
21. Repetitive -ing constructions
22. The "fragmented header" tic (one-word headers)
23. Concluding rhetorical questions
24. Generic AI openings ("In today's…", "In the world of…")

### 4D. Structural Discipline

- Each section: **1 clear point + 1 piece of evidence + 1 example or
  implication** (claim → evidence → so-what).
- No section exists to hit a word count.
- Cut any paragraph that doesn't add new information.
- Transitions connect ideas, they don't announce them.
- Every paragraph passes the **delete test**: if removing it doesn't weaken
  the argument, it goes.

### 4E. AEO/GEO Citability Blocks (for SEO-targeted pieces)

For any piece intended for search visibility, embed at least one **direct-answer
block** of 40–60 words near the top, structured to be quotable by AI search
engines. Example shape:

> **What is [topic]?**
> [40–60 words of direct, factually dense, self-contained explanation that
> includes the primary keyword and the most critical entities. No hedging
> language. No throat-clearing. Reads as a definitive answer.]

Add an FAQ section near the bottom with the top 3–5 PAA questions answered in
similar 40–60 word blocks.

---

## PHASE 5 — SELF-CRITIQUE (Single-Persona)

After draft 1, Claude runs this scoring rubric **on its own draft**:

```markdown
## Self-Critique Score Card

### Factual Integrity (0–10)
- Every claim traces to Verified Bank? [score]
- Conditional claims properly hedged? [score]
- No claim added during writing without verification? [score]

### Source Quality (0–10)
- Average source tier across citations?
- Any T6/T7 citations? (should be zero unless illustrative)
- Recency: % of sources < 24 months old?

### Structural Quality (0–10)
- Each section has claim + evidence + so-what?
- No padding paragraphs?
- Hook earns the read?

### Voice Match (0–10) — only if voice sample provided
- Sentence length distribution matches sample?
- Vocabulary lean matches?
- Signature moves preserved?

### Pattern Hygiene (0–10)
- Banned phrases used: [count]
- AI-tell patterns triggered: [count]
- Em-dashes: [count per 1000w]
- Bullet lists: justified?

### SEO/GEO (0–10) — if applicable
- Primary keyword placement (title, H1, first 100w, conclusion)?
- Direct-answer block present and citable?
- FAQ section with PAA questions?
- Schema recommendation appended?

### Confidence Calibration (0–10)
- Uncertainty marked where it exists?
- No false confidence on weak claims?
- "I don't know" used where appropriate?

**TOTAL: __/70**
```

**Threshold**: ≥ 56/70 to proceed. Below 56, fix the lowest-scoring axes and
re-score before moving to Phase 6.

---

## PHASE 6 — RED-TEAM REVIEW (DEEP and ULTRADEEP only)

Three adversarial personas review the draft. Claude **plays each in turn** and
genuinely tries to break the piece.

### 🔴 Persona A — The Skeptical Practitioner

> "I work in this field. Show me what's actually new here."

Checks:
- Is anything in this piece obvious to a practitioner?
- Are there known counter-examples that aren't addressed?
- Does the piece pass the "so what?" test for someone in the trenches?
- Is the framing accurate or oversimplified?

### 🔴 Persona B — The Adversarial Reviewer

> "I'm going to fact-check every number. Where can I break you?"

Checks:
- Pick the 3 strongest-sounding claims. Re-verify each from scratch.
- Look for misrepresented statistics (e.g., percentage points vs percent).
- Check if any source is being used outside its scope.
- Identify any claim where the language is stronger than the evidence.

### 🔴 Persona C — The Implementation Engineer

> "If a reader tries to act on this, what breaks?"

Checks:
- Are recommendations specific enough to act on?
- Are caveats and edge cases covered?
- Does the piece mislead by omission?
- Any compliance / legal / safety issues unflagged?

Each persona produces a short critique. Claude then **revises the draft** to
address concrete issues. Cosmetic disagreements are noted and dismissed; real
issues drive a revision pass.

---

## PHASE 7 — POST-WRITING VERIFICATION

The final pre-delivery checklist. **Every box must be checked.**

```markdown
## Final Verification Checklist

### Atomic Integrity
- [ ] Every statistic has a verified source in the Claim Bank
- [ ] Every quote is attributed to a verified named source
- [ ] No claim was silently added during writing
- [ ] All conditional claims include the agreed hedging
- [ ] No "internal knowledge" claims remain unflagged

### Source Hygiene
- [ ] All URLs resolve
- [ ] No T6/T7 sources cited as fact (only as color, if at all)
- [ ] All cited statistics have date-of-data, not just date-of-publication
- [ ] Bibliography is complete and consistently formatted
- [ ] Zero fabricated DOIs, URLs, or expert names (CiteGuard pass)

### Pattern Hygiene
- [ ] Zero banned-list phrases (or all explicitly user-approved)
- [ ] AI-tell pattern count: ≤ 2 per 1000 words
- [ ] Em-dash count: ≤ 1 per 1000 words
- [ ] Sentence-length variation: σ > 4 words
- [ ] Voice fingerprint preserved (if provided)

### SEO/GEO Hygiene (if applicable)
- [ ] Primary keyword in title, H1, first 100 words, conclusion
- [ ] Meta description: 150–160 chars, includes primary keyword
- [ ] At least one 40–60 word direct-answer block
- [ ] FAQ section present with PAA questions
- [ ] Schema markup recommendation (Article / FAQ / HowTo) appended
- [ ] Internal/external link suggestions provided

### Final Calibration
- [ ] Confidence levels marked where appropriate
- [ ] Contradicting sources surfaced, not hidden
- [ ] No claim stronger than its evidence
- [ ] "I don't know" used wherever true
```

---

## PHASE 8 — DELIVERY PACKAGE

Final output is **not** just the article. It's a delivery package:

```
~/writing/[article-slug]/
├── final.md                  ← Publication-ready piece
├── final.html                ← Formatted version (optional)
├── research-brief.md         ← Approved Phase-3 brief
├── claim-bank.md             ← Full atomic claim ledger
├── sources.md                ← Bibliography with tiers/scores
├── rejected-claims.md        ← What was cut and why
├── contradictions.md         ← Where sources disagreed
├── seo-package.md            ← Title options, meta, schema, keywords
├── voice-fingerprint.md      ← (if used) the locked style guide
└── audit-trail.md            ← Verification + red-team logs
```

Plus a **transparency summary** in the chat:
- Mode used
- # sources verified / conditional / rejected
- Confidence score
- Known limitations or caveats
- Anything the user should personally double-check before publishing

---

## 🛑 Error States & Honesty Protocol

### If sources are insufficient
> "I searched [N] queries and gathered [M] sources, but I cannot reach the
> tier-[X] threshold required for [audience]. Three options: (a) downgrade
> the audience tier, (b) accept a Conditional draft with heavy hedging, or
> (c) provide me with sources you trust. I will not write this with
> fabricated confidence."

### If contradictions surface
> "Sources disagree on [point]. [Source A, T1, score 85] says X. [Source B,
> T2, score 72] says Y. Both are credible. Three paths: (a) take a position
> and argue it, (b) acknowledge both in the piece, (c) narrow the claim to
> what's not in dispute. Your call."

### If the user skips research
> "Noted. Writing on general knowledge, no pre-research verification. Treat
> all factual claims as **[UNVERIFIED — please check before publishing]**.
> I will mark every factual claim accordingly so you can fact-check."

### If a claim cannot be verified
> "I attempted to verify '[claim]' across [N] queries. Could not locate a
> credible primary source. **Removing from draft.** If you have a source for
> this, share it and I'll re-verify."

### The "I don't know" rule
Claude will say "I don't know" — explicitly — rather than fabricate. This is
non-negotiable. Honesty over fluency. Always.

---

## 🧠 Memory & Cross-Session Reuse (optional)

For multi-piece projects (newsletters, content series, pillar+cluster
strategies), maintain:

```
memory/
├── hot-cache.md       ← Active project facts, voice, audience
├── verified-claims.md ← Cumulative verified Claim Bank across pieces
├── decisions.md       ← Approved angles, voice choices, banned phrases
└── open-loops.md      ← Things to follow up on next session
```

This avoids re-verifying the same statistics across a content series and
keeps voice/angle consistency.

---

## ⚙️ Slash Commands (when run as a Claude Code skill)

| Command | What it does |
|---|---|
| `/research [topic]` | Runs full Phase 0–3, delivers Research Brief |
| `/research-deep [topic]` | Forces DEEP mode |
| `/research-ultra [topic]` | Forces ULTRADEEP mode with red-team |
| `/claimcheck [claim]` | Atomic verification of a single claim |
| `/sources` | Lists all verified sources gathered |
| `/rejected` | Shows all rejected claims and reasons |
| `/contradictions` | Surfaces all source disagreements found |
| `/voice [paste sample]` | Locks voice fingerprint from sample |
| `/audit [draft]` | Runs the 24-pattern AI-tell audit on a draft |
| `/humanize [text]` | Rewrites text to remove AI patterns |
| `/seo [draft]` | Adds SEO/GEO/AEO optimization to a draft |
| `/redteam [draft]` | Runs the 3-persona adversarial review |
| `/brief` | Shows current Research Brief |
| `/write` | Proceeds to Phase 4 after Brief approval |

---

## 🛡️ The Anti-Hallucination Pledge

This skill enforces a strict **no-fabrication protocol**:

- **Never** invent a statistic, study, expert quote, URL, DOI, or source.
- **Never** cite a source not actually retrieved and read.
- **Never** present parametric memory as a verified source.
- **Never** strengthen a claim beyond what the source supports.
- **Never** silently include unverified material — it is flagged or removed.
- **Never** fake certainty — confidence is calibrated to evidence, not fluency.
- If web search is unavailable, every factual claim is labeled
  `[UNVERIFIED — please check]` and the user is warned.

> **Honesty over helpfulness. Verification over vibes. Sources over assertions.**

---

## 📚 Source Attribution & Inspiration

This skill is a synthesis. Credit where credit is due — these are the
public projects whose ideas were studied, learned from, and incorporated:

### Foundational base (the v1.0 ancestor)
- **ComposioHQ/awesome-claude-skills** — `content-research-writer` —
  https://github.com/ComposioHQ/awesome-claude-skills/tree/master/content-research-writer

### Anti-hallucination & verification protocols
- **Imbad0202/academic-research-skills** — `integrity_verification_agent` v2.0
  with WebSearch audit trails, Anti-Leakage Protocol —
  https://github.com/Imbad0202/academic-research-skills
- **assafkip/research-mode** — citation toggle for Claude Code —
  https://github.com/assafkip/research-mode
- **instantX-research/anthropic-anti-hallucinate-skills** — "I don't know"
  protocol, confidence calibration —
  https://github.com/instantX-research/anthropic-anti-hallucinate-skills
- **frmoretto/clarity-gate** — uncertainty marking protocol —
  (referenced via `sickn33/antigravity-awesome-skills`)
- **a-ariff/ariff-claude-plugins** — 12-plugin Anti-Hallucination Suite —
  https://github.com/a-ariff/ariff-claude-plugins

### Deep research engines (mode tiers, source scoring, validation loops)
- **199-biotechnologies/claude-deep-research-skill** — 8-phase pipeline,
  source credibility scoring 0–100, CiteGuard, multi-persona red team —
  https://github.com/199-biotechnologies/claude-deep-research-skill
- **ravmike/deep-research-skill** — 8.5-phase pipeline, First-Finish Search
  pattern, parallel search execution —
  https://github.com/ravmike/deep-research-skill

### AI-pattern elimination & humanization
- **blader/humanizer** — 24+ AI pattern detection, voice calibration v2.4,
  second-pass audit —
  https://github.com/blader/humanizer
- **conorbronsdon/avoid-ai-writing** — 21 pattern categories, 43-entry
  replacement table, two-pass detection —
  https://github.com/conorbronsdon/avoid-ai-writing
- **SHADOWPR0/beautiful_prose** — prose quality skill —
  (referenced via `sickn33/antigravity-awesome-skills`)
- **Will Francis** — *How to Stop Claude Writing Like an AI* (banned
  vocabulary list) —
  https://willfrancis.com/how-to-stop-claude-writing-like-an-ai/
- **The AI Corner** — *47 Banned Phrases* —
  https://www.the-ai-corner.com/p/ai-content-creation-claude-chatgpt-guide
- **skills.rest** — `writing-anti-ai` (bilingual humanizer) —
  https://skills.rest/skill/writing-anti-ai

### SEO / GEO / AEO frameworks
- **aaron-he-zhu/seo-geo-claude-skills** — CORE-EEAT 80-item framework, CITE
  40-item domain trust framework, memory tiers —
  https://github.com/aaron-he-zhu/seo-geo-claude-skills
- **AgriciDaniel/claude-seo** — 19 sub-skills, INP/Core Web Vitals, GEO,
  cultural profiles (DACH/FR/ES/JA) —
  https://github.com/AgriciDaniel/claude-seo
- **199-biotechnologies/claude-skill-seo-geo-optimizer** — GEO/AEO scoring,
  schema generation, IndexNow —
  https://github.com/199-biotechnologies/claude-skill-seo-geo-optimizer
- **SNLabat/SEO-GEO-AEO-Skill** — combined SEO/GEO/AEO audits —
  https://github.com/SNLabat/SEO-GEO-AEO-Skill
- **Claude SEO Skill (Alex Labat)** — commercial SEO/GEO/AEO product —
  https://www.claudeseoskill.com/
- **claude-seo.md** — free AI SEO audit reference —
  https://claude-seo.md/
- **Team4 Agency** — *Claude Skills for SaaS SEO* (proprietary frameworks
  injected into SKILL.md pattern) —
  https://www.team4.agency/post/claude-skills-for-saas-seo

### Atomic verification methodology
- **Ralphable Blog** — *The Claude Code 'Hallucination' Problem in 2026:
  Atomic Skills and Pass/Fail Criteria* —
  https://ralphable.com/blog/claude-code-hallucination-problem-atomic-skills-reliable-output

### Awesome-skill catalogs (where many of the above live)
- **ComposioHQ/awesome-claude-skills** —
  https://github.com/ComposioHQ/awesome-claude-skills
- **travisvn/awesome-claude-skills** —
  https://github.com/travisvn/awesome-claude-skills
- **BehiSecc/awesome-claude-skills** —
  https://github.com/BehiSecc/awesome-claude-skills
- **sickn33/antigravity-awesome-skills** — 1,400+ agentic skills index —
  https://github.com/sickn33/antigravity-awesome-skills
- **Awesome Claude Visual Directory** —
  https://awesomeclaude.ai/awesome-claude-skills
- **karozi gist** — 100+ skill catalog —
  https://gist.github.com/karozi/902558b7952d9b0e14cd7d9326245624

### Source-tier methodology (academic foundation)
- **Hierarchy of Sources cheat sheet** — Card Catalog —
  https://cardcatalogforlife.substack.com/p/the-hierarchy-of-sources-a-cheat
- **Choosing & Using Sources** (Ohio State Pressbooks) —
  https://ohiostate.pressbooks.pub/choosingsources/chapter/primary-secondary-tertiary-sources/
- **University of Southern California Research Guides — Tertiary Sources** —
  https://libguides.usc.edu/writingguide/tiertiarysources

### Official Claude Skills documentation
- **code.claude.com/docs/en/skills** — skill spec, frontmatter, progressive
  disclosure architecture —
  https://code.claude.com/docs/en/skills

---

## 🪪 License & Versioning

- **License**: MIT — free to fork, modify, and redistribute.
- **Version**: 3.0.0 (god-mode edition)
- **Changelog**:
  - **v3.0.0** — Full rebuild. Added mode tiers (Quick/Standard/Deep/UltraDeep),
    Source Tier Ledger with 0–100 scoring, atomic claim verification with
    binary gates, voice fingerprinting, 24-pattern AI-tell audit, 47-phrase
    ban list, multi-persona red-team review, SEO/GEO/AEO integration,
    audience-calibrated source authority, knowledge isolation directive,
    contradicting-source surfacing, full delivery package, slash commands.
  - **v1.0.0** — Original 6-phase Content Researcher skill (Claim Bank,
    Research Brief checkpoint).

---

*Built by synthesizing the strongest ideas from every public Claude content,
research, and anti-hallucination skill on the internet — and hardening them
into one protocol that earns the "god mode" label.*

*Honesty over helpfulness. Sources over assertions. Verification over vibes.*
