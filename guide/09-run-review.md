# 9. Run review

Start Day 2 with a retrospective, then review every run of Day 1 the same way.

## Retrospective

Keep, change, try: two notes per person each, 10 minutes, then cluster them.

## One card per run

Open **III Implementation**. For each run, in this order:

1. **Guess**: write down what you expect the run did, before you look.
2. **Evidence**: **How it stopped**, **Checks** (patch guard, visible and hidden scenarios), **Open
   questions**, **Tests**. The agent's summary is a claim, not evidence.
3. **Code**: the **Patch**, high-risk files first (`HeatingSchedule.cs` is high).

On the card: run and ticket, your guess, how it stopped, scenarios green (e.g. 9/9), tests untouched
yes/no, open questions, minutes you needed.

## Pin every failure under a station

Hang each failed run under the station where the cause lies, not on the model:

| Station | The failure looked like |
| --- | --- |
| I Refine | The agent asked what the team knew, or a rule was missing |
| II Plan | Wrong files, a convention ignored |
| III Implementation | It stopped on a limit, or never finished |
| IV Review | A bad change would have gone through |

The fix goes into that station's prompt or gate, not into a bigger model.

## Done when

- [ ] Every run has a card, with the guess written first.
- [ ] Failed runs hang under their station.
- [ ] Each team applied **one** change to a prompt, a budget or a gate.

Next: [10. Verification](10-verification.md)
