# 6. Change an existing feature: adjustable holding band

This time the feature exists and you change it. That is harder than a new feature: the spec has to
say what changes **and** what stays as it is, and the review has to catch a change that quietly
breaks today's behaviour.

## The change

Today the thermostat holds the room within a fixed band of 0.5 °C around the target
(`Thermostat.Hysteresis`). The `HeatingDemand.feature` spec pins exactly that behaviour.

## Create the issues

This time the ticket starts as a GitHub issue, written by someone else. The factory reads it from your
repository:

- The issue's title and text are the ticket.
- The list under a heading **Acceptance criteria** is read as the ticket's acceptance criteria.
- The label **bug** makes it a bug. The factory then picks the bug-fix run type for it.
- Every issue gets a key: the repository name in capitals, without hyphens, plus the issue number.
  For `thermostat-anna` issue 3 is `THERMOSTATANNA-3`.

1. Open a terminal in your clone (`cd thermostat-<your-name>`). `gh` creates the issues in the
   repository of the folder you are in. Run both commands; each one prints the new issue's address.
   The second issue is for the [second example](#second-example-the-safe-target-range) at the end.

   ```bash
   gh issue create --title 'Let installers set the holding band per room' --body '
   Today the thermostat holds the room within a fixed band of 0.5 °C around the target. In rooms
   with floor heating the heating switches on and off too often; in old buildings the band is too
   narrow to be comfortable. Installers want to set the band per thermostat, between 0.2 °C and
   2.0 °C. A thermostat without a setting keeps working exactly as today.

   ## Acceptance criteria

   - The band can be set per thermostat between 0.2 °C and 2.0 °C
   - Without a setting the band is 0.5 °C, as today'
   ```

   ```bash
   gh issue create --title 'Reject target temperatures outside the safe range' --body '
   Users must not be able to set a target that is unsafe for the heating system or the room.

   ## Acceptance criteria

   - A target below 5 °C or above 30 °C is rejected
   - A rejected target leaves the current target unchanged'
   ```

   No terminal at hand? Create them on GitHub with **Issues → New issue** instead, copying title and
   text (the part between the single quotes).
2. The factory picks up new issues by itself; there is no need to restart it. They appear under
   **Needs you** and **I Refine**.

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

Where did the agent guess? Turn each guess into one line of `refinement/system.md`
([5, Improve the refinement prompt](05-new-feature.md#improve-the-refinement-prompt-every-guess-becomes-one-line)).

## Stages II to IV

Plan, implementation and review go as in exercise 5. Follow
[Stage II: Plan](05-new-feature.md#stage-ii-plan),
[Stage III: Implementation](05-new-feature.md#stage-iii-implementation) and
[Stage IV: Review](05-new-feature.md#stage-iv-review).

In the review, check one thing more than last time. **Did the pull request change an existing test or
an existing scenario?** Open `HeatingDemand.feature` and the `*Tests.cs` files in the diff. A
changed expected value of an old test is a red flag, because the thermostat's `AGENTS.md` forbids
weakening a test. If it happened, post it as a finding and do not merge.

## Second example: the safe target range

The issue "Reject target temperatures outside the safe range", which you created above, changes
`SetTarget`, which today accepts any value. Refine it the same way. The design question is what
"rejected" means:

- an exception;
- a clamp to the nearest limit;
- a return value.

The acceptance criteria say the target stays unchanged. Does your rule say what the caller gets?

## Done when

- [ ] The issue has the approved spec, with a rule that keeps the 0.5 °C default.
- [ ] The pull request changes no existing test or scenario, or you posted a finding about it.
- [ ] After merging, `dotnet test` passes, and the old `HeatingDemand.feature` scenarios still run unchanged.

## Extra: night mode, from an existing issue

Time left? Take one more ticket through the same loop. In your clone, create the issue:

```bash
gh issue create --title 'Night mode lowers the target temperature' --body '
At night the thermostat should save energy by heating less.

## Acceptance criteria

- Between 22:00 and 06:00 the effective target is 3 °C below the set target
- Outside those hours the set target applies'
```

Then open **I Refine**, choose the issue and click **Start refinement**. From there it goes as above.
Ask yourself: is 06:00 still night?

Next: [7. Bug, refactoring, judgement](07-bug-and-refactoring.md)
