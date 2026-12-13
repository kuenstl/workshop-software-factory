# 14. End-to-end run

You run the whole line once, with the prompts you improved in the last two days: one new feature and
one refactoring, from an idea to a merged pull request. You time every station and find the
constraint of your line.

## Before you start

- Your factory folder holds your best prompts ([3](03-your-factory-folder.md), [12](12-prompt-lab.md)).
- Decide **where** you run it: on the thermostat copy (everything is prepared), or on your own
  repository ([16. Your own repository](16-your-own-repository.md)). Do the second if your repository is
  ready: that is the real test.
- Your map from [1. Map your process](01-map-your-process.md) is the baseline.

## The two items

1. **A new small idea.** Do not write a ticket. Open **I Refine → New feature** and describe the idea in
   your own words, as in [exercise 5, option A](05-refine.md#option-a-a-new-idea-boost). Thermostat ideas that fit: a
   *vacation mode that sets 12 °C and returns by itself on a date*, or *a minimum comfort target while
   someone is home*.
2. **A refactoring idea.** Pick a class you would like to clean up, for example `UsageStatistics`
   (look at its `try`/`catch`) or `HeatingSchedule` if you did not refactor it yet. Create the issue with
   `gh issue create` and tick **Behaviour must not change (refactoring)** when you refine it
   ([exercise 7](07-bug-and-refactoring.md#refactoring-the-heating-schedule)).

Run both through all stages: **I Refine, II Plan, III Implementation, IV Review**, then merge on GitHub
yourself, or write down why you did not.

## The flow sheet

One line per station and item. The trainer stops the time with you, and the factory has most numbers:

| Station | In | Out | Waiting before | Interventions (count, reason) | Gate result |
| --- | --- | --- | --- | --- | --- |
| I Refine | | | | | Definition of Ready |
| II Plan | | | | | Plan review: 5 checks |
| III Implementation | | | | | Checks: build, tests, hidden scenarios, guard |
| IV Review | | | | | Findings accepted / dismissed |
| Merge (you) | | | | | |

On **Metrics** read **Lead time**, **Station times** (per station and per run), **flow efficiency**,
**Autonomy and quality** (runs without your help, patch-guard rejects), **Cost** and **Gates and
noise**.

## Read it

The constraint is the station with the **largest queue in front of it**, not necessarily the slowest
work. Typically the agent's time is minutes, and waiting for people and builds is hours. Name:

- your **slowest** station;
- your **weakest gate**: the check that let something through, or blocked something harmless;
- **one fake approval**: a moment where someone clicked approve without really checking;
- **three improvements** to the line, each in a place you can change: a prompt, a budget, a gate or a
  rule. Compare your flow efficiency with the map from yesterday.

## Done when

- [ ] A timed run per team for both items, with the flow sheet filled in.
- [ ] The top three improvements to your line. They go into [15. Team agreement](15-team-agreement.md).

Next: [15. Team agreement](15-team-agreement.md)
