# 15. Team agreement

The workshop ends with a written agreement of how **your team** works with the factory. It is about
your own work, not about infrastructure or a rollout to other teams. About 40 minutes, one page.

Copy the template into a file in your repository (for example `docs/factory-agreement.md`) and fill it in.

```markdown
# How we work with the factory

## Numbers we watch (each speed number has a quality partner)

| Speed | Quality partner | Where we read it |
| --- | --- | --- |
| Lead time per ticket | Rework rate | Metrics: Lead time, Autonomy and quality |
| Runs without human help | Patch-guard rejects and runs over budget | Metrics: Autonomy and quality, Cost |
| Review time per pull request | AI review noise | Metrics: Gates and noise |

The numbers belong to the team. We never use them to rate a person.

## Which tickets go to the factory

- Yes: <for example small features with a clear spec, bugs with a reproduction, tests for untested code>
- Not yet: <for example schema changes, anything touching security or the boiler logic>
- Never: <for example tickets without acceptance criteria>

## Which risk tiers may run alone

| Tier | Paths (from `risk-zones.yaml`) | Review by |
| --- | --- | --- |
| Low | tests, docs | AI review only |
| Medium | production code | AI review plus one person |
| High | build and package settings, heating logic | two people |

The factory sorts and raises tiers; the number of people is set in <branch protection / CODEOWNERS>.

## Review rules

- Blocking findings: <...>   Notes only: <...>
- A changed expected value in an existing test blocks the merge until the reason is on the pull request.
- The agent's own summary is never evidence.

## Our top risks (pre-mortem)

1. <...>
2. <...>
3. <...>

Next review of this agreement: <date>
```

## Pre-mortem

Imagine: **six months from now the factory was switched off. Why?** Each person writes three reasons
on notes, you cluster them, and the top three go into the agreement as risks, each with one thing you
do today to prevent it. Typical answers: nobody read the reviews, one expensive bad night run, the
numbers became a target, the prompts rotted, the people who knew left.

Two rules for choosing numbers (Goodhart's law): every speed number gets a quality partner, and a number
that becomes a goal stops being a good measure.

## Done when

- [ ] A written team agreement with three numbers (each with a quality partner), ticket rules, risk
      tiers and review rules, and the top pre-mortem risks.

Next: [16. Your own repository](16-your-own-repository.md)
