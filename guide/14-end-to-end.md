# 14. End-to-end run

Run the whole line once with your improved prompts, time every station, and find your constraint. Use
the thermostat or, if it is ready, your own repository ([16](16-your-own-repository.md)).

## The two items

1. **A small new idea**, via **I Refine → New feature**, as in [5, option A](05-refine.md#option-a-a-new-idea-boost).
   For example: *a vacation mode that sets 12 °C and ends by itself on a date*.
2. **A refactoring** of a class you would like to clean up, such as `UsageStatistics`. Create the issue
   and tick **Behaviour must not change** ([7](07-bug-and-refactoring.md#refactoring-the-heating-schedule)).

Take both through all four stages, then merge on GitHub, or write down why not.

## The flow sheet

| Station | In | Out | Waiting before | Interventions | Gate result |
| --- | --- | --- | --- | --- | --- |
| I Refine | | | | | Definition of Ready |
| II Plan | | | | | Plan review |
| III Implementation | | | | | Checks |
| IV Review | | | | | Findings accepted / dismissed |
| Merge | | | | | |

**Metrics** has most numbers: **Lead time**, **Station times**, **Autonomy and quality**, **Cost**.

## Read it

The constraint is the station with the **longest queue in front of it**, usually a human one. Name:

- your slowest station;
- your weakest gate;
- one approval nobody really checked;
- three improvements, each to a prompt, a budget, a gate or a rule.

Compare with your map from [1](01-map-your-process.md).

## Done when

- [ ] A filled flow sheet for both items.
- [ ] Three improvements. They go into [15](15-team-agreement.md).

Next: [15. Team agreement](15-team-agreement.md)
