# 5. Change an existing feature: adjustable holding band

This time the feature exists and you change it. That is harder than a new feature: the spec has to
say what changes **and** what stays as it is, and the review has to catch a change that quietly
breaks today's behaviour.

## The change

Today the thermostat holds the room within a fixed band of 0.5 °C around the target
(`Thermostat.Hysteresis`). The `HeatingDemand.feature` spec pins exactly that behaviour.

## Create the issue

1. In your repository on GitHub, click **Issues → New issue** and create this issue:

   **Title**

   ```text
   Let installers set the holding band per room
   ```

   **Text**

   ```markdown
   Today the thermostat holds the room within a fixed band of 0.5 °C around the target. In rooms
   with floor heating the heating switches on and off too often; in old buildings the band is too
   narrow to be comfortable. Installers want to set the band per thermostat, between 0.2 °C and
   2.0 °C. A thermostat without a setting keeps working exactly as today.

   ## Acceptance criteria

   - The band can be set per thermostat between 0.2 °C and 2.0 °C
   - Without a setting the band is 0.5 °C, as today
   ```

2. Restart the factory so it reads the new issue: right-click its icon in the notification area,
   choose **Quit**, then start **Software Factory** again.

## Stage I: Refine

1. Open **I Refine**, choose the issue and click **Start refinement**.
2. Under **In the code today**, the agent lists what is **Already there** and what is **To change**.
   Check both lists against the code:
   - **Already there**: the fixed band of 0.5 °C, `Demand` with Heat, Hold and Off, and the spec
     `HeatingDemand.feature`.
   - **To change**: a way to set the band, and the check of its range.

   If the agent missed something, say so in your first answer.
3. Settle the design questions in the grilling rounds. Decide them; do not let the agent guess:

   | Question | One possible answer |
   | --- | --- |
   | What happens to a band outside 0.2–2.0 °C? | `Rejected with an ArgumentOutOfRangeException; the band stays as it was.` |
   | Set when the thermostat is created, or later too? | `Both: a constructor parameter and a method.` |
   | Is the band applied on both sides of the target? | `Yes, symmetrically, as today.` |

4. In **Rules**, make sure there is a rule for the default ("Without a setting, the band shall be
   0.5 °C"). That rule keeps today's behaviour, and with it `HeatingDemand.feature`, valid.
5. Click **Check against today's code**. The new scenarios must fail; the default scenario passes
   already, because it is today's behaviour.
6. Click **Approve and write to GitHub Issues**. The factory writes the sub-issues and the spec
   comment to the existing issue.

## Stages II to IV

Plan, implementation and review go as in exercise 4. Follow
[Stage II: Plan](04-new-feature.md#stage-ii-plan),
[Stage III: Implementation](04-new-feature.md#stage-iii-implementation) and
[Stage IV: Review](04-new-feature.md#stage-iv-review).

In the review, check one thing more than last time. **Did the pull request change an existing test or
an existing scenario?** Open `HeatingDemand.feature` and the `*Tests.cs` files in the diff. A
changed expected value of an old test is a red flag, because the thermostat's `AGENTS.md` forbids
weakening a test. If it happened, post it as a finding and do not merge.

## Second example: the safe target range

Issue 2 of the [backlog](03-backlog.md) changes `SetTarget`, which today accepts any value. Refine it
the same way. The design question is what "rejected" means:

- an exception;
- a clamp to the nearest limit;
- a return value.

The acceptance criteria say the target stays unchanged. Does your rule say what the caller gets?

## Done when

- [ ] The issue has the approved spec, with a rule that keeps the 0.5 °C default.
- [ ] The pull request changes no existing test or scenario, or you posted a finding about it.
- [ ] After merging, `dotnet test` passes, and the old `HeatingDemand.feature` scenarios still run unchanged.

Next: [6. Bug, refactoring, judgement](06-bug-and-refactoring.md)
