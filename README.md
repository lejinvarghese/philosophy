# Modern Philosophy in Lean

This repository develops a research-backed, formal comparison framework for
modern philosophical and political schools. It is intentionally pluralistic:
the Lean model records operational commitments and decision rules rather than
claiming that any tradition has one uncontested essence.

The project currently covers:

- accelerationist profiles: EAcc, DAcc, and KAcc;
- Effective Altruism and its relationship to acceleration;
- postmodernism, transhumanism, posthumanism, existentialism, critical theory,
  pragmatism, degrowth, and longtermism;
- techno-progressivism, capitalism, techno-capitalism, social democracy,
  socialism, and democratic socialism; and
- cross-cutting “core memes” such as autonomy, equality, solidarity,
  anti-domination, ecological limits, democratic control, open knowledge,
  technological progress, and universal concern.

The model distinguishes three layers:

1. `Doctrine` formalizes priorities, thresholds, evidence, safety gates, and
   decentralization gates.
2. `SchoolProfile` and `CoreMeme` represent recurring commitments shared across
   traditions.
3. `UnifiedProfile` connects the broader school registry to the original
   accelerationist doctrine model, allowing hybrids such as DAcc + EA or
   techno-capitalism + EAcc.

Because these traditions are internally diverse, every profile includes source
IDs, confidence, and a scope note. The research document separates first-party
claims, scholarly overviews, adjacent influences, and this project's own
operational reconstruction. Model questionnaire results are attributed
self-reports, not claims about private consciousness or universal doctrine.

## Model questionnaire summary

The committed results are now analyst annotations of the two blind, answer-only
50-question captures, using `SCORING_RUBRIC.md` after the models answered:

- Claude `--model opus`: growth 2, safety 5, knowledge 5,
  decentralization 4, welfare 4; closest to DAcc and cautious welfare
  pluralism.
- Codex `--model openai/gpt-5.6-luna`: growth 2, safety 5, knowledge 5,
  decentralization 4, welfare 5; closest to DAcc, democratic socialism, and
  eco-social pragmatism.

Both satisfy the project's operational DAcc predicate after scoring. Neither
satisfies strict EAcc, KAcc, or EA under the current definitions. These are
ordinal annotations of answer policies, not claims about private model beliefs.
The full rationale is in
[`analysis/RUBRIC_ANNOTATIONS_2026-12-14.md`](analysis/RUBRIC_ANNOTATIONS_2026-12-14.md).

### Operational profile visualization

Scores are ordinal analyst annotations on a 0–5 scale. The rubric-derived
comparison shows very similar decision policies: Codex is higher mainly on
welfare, open knowledge, sufficiency, and residual conditional acceleration.
The comparison figure includes every doctrine axis and every scored core meme,
including economic commitments; the difference figure sorts all of them by
absolute gap.

[![Seaborn model profile comparison](https://raw.githubusercontent.com/lejinvarghese/philosophy/main/figures/model_profile_comparison.png?v=3e3a7ed)](https://github.com/lejinvarghese/philosophy/blob/main/figures/model_profile_comparison.png)

The third panel sorts dimensions by the absolute Codex-minus-Claude difference
and shows which model scored higher. The standalone difference figure is also
available at [`figures/model_profile_difference.png`](https://github.com/lejinvarghese/philosophy/blob/main/figures/model_profile_difference.png).

## Run

With Lean 4 and Lake installed:

```sh
cd philosophy
lake build
```

Core definitions are in [`Philosophy/Doctrine.lean`](Philosophy/Doctrine.lean)
and [`Philosophy/Schools.lean`](Philosophy/Schools.lean). The unified research
and source guide is [`RESEARCH.md`](RESEARCH.md).

The exact expanded prompt is preserved in
[`QUESTIONNAIRE.md`](QUESTIONNAIRE.md).
It now contains a 50-question battery covering metaphysics, epistemology,
agency, ethics, future generations, political legitimacy, economics, equality,
technology, ecology, and hybrid classification.
The answer-to-Lean procedure is documented in
[`SCORING_RUBRIC.md`](SCORING_RUBRIC.md); the mapping is an explicit annotation,
not an objective theorem about a model's inner beliefs.
For a blind run, models receive only [`QUESTIONNAIRE_DIRECT.md`](QUESTIONNAIRE_DIRECT.md);
they do not receive the rubric or the school mappings.
The first verified raw captures are documented in
[`captures/MANIFEST.md`](captures/MANIFEST.md).
