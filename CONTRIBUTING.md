# Contributing to Content Researcher — God Mode Edition

Thanks for considering a contribution. This skill gets better when more people who actually use it for real writing share what they've learned.

---

## Ways to Contribute

### 🐛 Report a bug
Something not behaving as documented? Open an issue using the **Bug Report** template.

### 💡 Suggest a feature
Have an idea for a new pattern, phase, or capability? Open an issue using the **Feature Request** template.

### 🔧 Submit a PR

PRs especially welcome in these areas:

1. **New AI-tell patterns** — we're at 24 documented patterns. The ecosystem keeps finding more. If you spot a recurring AI tell that isn't on the list, add it with an example.
2. **Phrase ban list extensions** — the current 47-phrase list is English-focused. Other languages and domain-specific banned phrases (academic, legal, financial) would all be valuable.
3. **Industry-specific source tiers** — the Source Tier Ledger is general. Legal writing has different authority hierarchies (court > statute > restatement > law review > legal blog) than medical writing (peer-reviewed > guidelines > review article > textbook). Specialized tier maps for specific industries would help a lot.
4. **Workflow examples** — drop a real anonymized end-to-end run (your prompt → research brief → claim bank → final draft) into `examples/`. These are the most useful onboarding material for new users.
5. **Translations** — `SKILL.md` translated into other languages so non-English writers can use it.
6. **Schema for Phase 8 outputs** — JSON schema for the claim-bank.md, sources.md, etc., so other tools can consume them.

---

## How to Submit a PR

1. Fork the repo
2. Create a branch with a clear name: `feat/add-legal-source-tier`, `fix/em-dash-pattern-false-positive`, `docs/translate-skill-spanish`
3. Make your change
4. If you're adding a pattern or rule, **include a before/after example** showing what the rule catches
5. Update [CHANGELOG.md](./CHANGELOG.md) under the `[Unreleased]` section
6. Open the PR with a description that explains: **what changed, why, and how to test it**

---

## Style Guide for SKILL.md Edits

When editing `SKILL.md` itself:

- **Keep the iron-law tone.** This skill is opinionated. Hedging and softness defeat the point.
- **Examples beat abstractions.** If you add a rule, give a concrete example of what it catches.
- **Number your additions.** If you add a pattern, give it a number that fits the existing sequence.
- **Don't add patterns without testing them.** If a rule produces false positives in normal human writing, it doesn't go in.
- **Match the existing structure.** Same heading levels, same emoji conventions (or none), same phrase-list formatting.

---

## What NOT to Contribute

- **Don't add bloat.** The skill is already long. New additions should earn their place by solving a real problem multiple users have hit.
- **Don't soften the rules.** "Could be considered" / "might be" / "potentially" weakens enforcement. Rules are rules.
- **Don't add features that require external API keys.** This skill works in pure Claude — no paid services, no MCP dependencies. Optional integrations can go in a separate `integrations/` folder, but the core skill stays standalone.
- **Don't add patterns based on a single anecdote.** Patterns need to be reproducible and have at least 2–3 documented examples.

---

## Code of Conduct

Be decent. Disagree about ideas, not people. PRs and issues from anyone are welcome regardless of background, experience level, or which AI tools they use.

If someone's behavior is making the project worse, the maintainer reserves the right to remove their content and block them from future participation.

---

## Questions?

Open an issue with the `question` label, or @ the maintainer in a discussion.

---

*Honesty over helpfulness. Sources over assertions. Verification over vibes.*
