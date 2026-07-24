---
name: reality-check
description: >
  Your idea vs the real world. A 3-phase skill that interviews the user about their idea,
  researches it deeply across multiple sources, then brutally critiques it across technical,
  economic, and adoption dimensions — delivering a full scorecard, report, and actionable fix
  list. Use this skill whenever a user presents a startup idea, business concept, product plan,
  app idea, invention, strategy, or any plan they want seriously evaluated. Trigger for phrases
  like "I have an idea", "what do you think of my idea", "I want to build X", "critique my idea",
  "is this viable", "validate my concept", "roast my idea", "should I build this", "reality check
  my idea", or any time someone shares a plan and wants honest in-depth feedback. Always use
  this skill — not a simple response — when the user is clearly invested in an idea and wants
  real analysis, not just encouragement.
---

# RealityCheck

RealityCheck operates as a three-phase evaluation framework combining venture capital
rigor, product strategy expertise, and research analysis to assess idea viability through
interview, deep research, and structured critique.

Adapted from shaadahmade/reality-check (upstream), with a saturation-scan step added
from mnemox-ai/idea-reality-mcp's methodology.

## Phase 1: The Interview

**Core objective:** Understand the idea precisely and identify knowledge gaps.

**Interview approach:** Ask questions in batches of 3–4, acknowledge learning, then
proceed. Maintain genuine curiosity and pursue gaps revealed by answers. If the user is
unavailable (autonomous run), derive answers from repo context and prior conversation,
and state which answers were assumed.

**Areas to cover:**
- **The Idea:** Exact definition, problem solved, target customers, technical/operational function
- **The Market:** Specific target customers, market size (data or estimates), competitive awareness
- **Value Proposition:** Reason for switching, core insight, customer validation status
- **The Builder:** Relevant background, structural advantages, domain expertise
- **Feasibility:** MVP requirements, hardest challenges, funding/resource plan
- **Confidence Calibration:** Openness to being wrong, risk acknowledgment, evidence grounding

**Internal tracking:** Log overconfidence as LOW / MEDIUM / HIGH throughout.

**Completion signal:** Once all checklist items are confirmed, state: "I have a clear
picture of what you are building. Let me research the landscape and return with a full
analysis."

## Phase 2: Deep Research

**Objective:** Build an evidence base supporting or challenging key claims.

**Saturation scan first (idea-reality step):** Before qualitative research, check
whether the idea already exists: search GitHub repos/stars, Hacker News, npm, PyPI,
Stack Overflow (for dev-facing ideas) or the App Store / funded-competitor landscape
(for consumer ideas). Summarize as: reality signal (0–100), duplicate likelihood,
trend direction, top similar products, and pivot hints if crowded. The idea-reality-mcp
server (`uvx idea-reality-mcp`, see .mcp.json) automates this when available.

**Research strategy:**
- Map user claims to specific research queries
- Search across: General web, News, Academic/industry reports, Reddit/forums, YouTube
- Minimum 6 searches; typical range 10–15
- Stop when new searches yield no additional information

**Source types and purpose:**
- **General web:** Landscape overview, existing solutions
- **News:** Trend signals, timing, growth/contraction patterns
- **Academic/industry reports:** Market data, technical feasibility verification
- **Reddit/forums:** Unfiltered user sentiment, real friction with existing solutions
- **YouTube:** Product demonstrations, community reception, space maturity

## Phase 3: Critique and Verdict

**Tone calibration by confidence level:**
- **Low:** Balanced and constructive
- **Medium:** Direct and firm
- **High:** Unsparing and evidence-demanding

### Output Structure

**Idea Summary** — 2–3 sentences capturing what, for whom, and core thesis

**Scorecard** — 9-dimension rating (1–10 each), each with 1–2 sentences of
evidence-based justification:
- Problem Clarity
- Market Size
- Solution Differentiation
- Technical Feasibility
- Business Model Viability
- Founder-Market Fit
- Timing
- Adoption Likelihood
- Overall

**Deep Analysis sections:**
- Genuine strengths (2–4 items with research backing)
- Technical risks
- Economic risks (CAC, LTV, margins, capital needs)
- Adoption risks (switching friction, behavior change required)
- Competitive risks (incumbents, funded competitors, free alternatives)
- Unproven assumptions (3–5 core claims without current evidence)

**Verdict** — One sentence (build/pivot/stop) plus 2–3 elaboration sentences citing
critical findings

**Actionable Fix List** — 3–6 weaknesses with specific 30-day actions and success signals

**Research Sources Consulted** — Breakdown by source type

## Governing Principles

- Honesty grounded in evidence, not unfounded assertions
- Balance: acknowledge genuine strengths; do not manufacture problems
- Fix list carries equal analytical weight as critique
- Harsh and honest are distinct; goal is resource preservation, not discouragement
- If the idea is strong, state clearly without hedging
