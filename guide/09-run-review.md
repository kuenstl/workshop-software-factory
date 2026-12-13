# 9. Run review

Day 1 left runs behind. You review each of them the same way, whether it finished, got stuck or ran
overnight. The factory has no morning report; you read the run's page yourself. This page also holds
the retrospective of the day.

## Retrospective of the last day

Keep, change, try: two notes per person on each, 10 minutes, then cluster them on the wall.

## One card per run

Open **III Implementation**. It lists the latest runs. For each run make one card:

| Field | Where you find it |
| --- | --- |
| Run, ticket, run type | Heading of the run's page |
| **Guess:** what did you expect before you looked? Write it first | Your prediction from the last wrap-up |
| Stopped on its own, with a reason | **How it stopped** |
| Tests untouched | **Checks** (patch guard) and **Patch** |
| Scenarios green, e.g. 9 / 9 | **Checks**: the visible and the hidden scenarios |
| Open questions of the agent | **Open questions** |
| Minutes you needed to review | Your watch |

Read in three steps, always in this order:

1. **Guess**: write down what you expect the run did.
2. **Evidence**: **How it stopped**, **Checks**, **Open questions**, **Tests**. The agent's own summary
   is a claim, not evidence.
3. **Code**: the **Patch**, high-risk files first. Risk comes from the paths in
   [`risk-zones.yaml`](03-your-factory-folder.md#what-is-in-it): `HeatingSchedule.cs` is high.

A confident summary makes you accept too much. Your written guess keeps you honest.

## Pin every failure under a station

Hang each failed run's card under the station where the cause lies. Do not blame the model first.

| Station | The failure looked like |
| --- | --- |
| I Refine | The agent asked what the team knew, or a rule was missing |
| II Plan | Wrong files, a convention ignored |
| III Implementation | It stopped on a limit, or never finished |
| IV Review | A bad change would have gone through |

A timeout or a laptop that went to sleep is a setup problem, not a station. The fix goes into the
station's prompt or gate ([3. Your factory folder](03-your-factory-folder.md)), not into a bigger
model.

## Metrics of the runs

Open **Metrics**. **Autonomy and quality** shows how many runs finished without your help and how
often the patch guard rejected a patch. **Cost** shows tokens and runs over their budget.

## Done when

- [ ] Every run has a card, with your guess written before the evidence.
- [ ] Failed runs hang under their station.
- [ ] Each team picked **one** change to a prompt, a budget or a gate, and applied it before the next run.

Next: [10. Verification](10-verification.md)
