# 15. Team agreement

One page on how **your team** works with the factory. About 40 minutes. Copy the template into your
repository, for example `docs/factory-agreement.md`, and fill it in.

```markdown
# How we work with the factory

## Numbers we watch (each speed number has a quality partner)

| Speed | Quality partner | Where we read it |
| --- | --- | --- |
| Lead time per ticket | Rework rate | Metrics: Lead time, Autonomy and quality |
| Runs without human help | Patch-guard rejects, runs over budget | Metrics: Autonomy and quality, Cost |
| Review time per pull request | AI review noise | Metrics: Gates and noise |

The numbers belong to the team. We never use them to rate a person.

## Which tickets go to the factory

- Yes: <for example small features with a clear spec, bugs with a reproduction>
- Not yet: <for example schema changes, security>
- Never: <for example tickets without acceptance criteria>

## Who reviews which risk tier

| Tier | Paths (from `risk-zones.yaml`) | Review by |
| --- | --- | --- |
| Low | tests, docs | AI review only |
| Medium | production code | AI review plus one person |
| High | build settings, heating logic | two people |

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

**Six months from now the factory was switched off. Why?** Each person writes three reasons, you
cluster them, and the top three go into the agreement, each with one thing you do today against it.

## Done when

- [ ] The agreement is filled in: numbers, ticket rules, risk tiers, review rules, top risks.

Next: [16. Your own repository](16-your-own-repository.md)
