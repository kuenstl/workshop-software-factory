# 6. Implement: plan, run, review

Take the ticket from [5](05-refine.md) to a merged pull request: **II Plan**, **III Implementation**,
**IV Review**.

## Stage II: Plan

1. Open **II Plan**, choose your ticket and click **Write plan**.
2. Check every task: does it name its **files**, its **scenario** and its **unit tests**? Is its size
   (S, M, L) something you would do in one sitting? **Edit**, **Split**, **Remove** or **Add task**.
3. The run type should be `implement-ticket`.

Do not approve yet: **Approve and start** starts the run at once.

### Improve the planning prompt

Had to add something by hand? Add one line to `planning/plan.md` (or `research.md`), with the reason.
Example: `Every task names the test file it changes, because a task without a test cannot be checked.`

## Risk, parallel runs and the plan swap

1. **Risk.** Each task has a risk tier from `risk-zones.yaml`. A high tier lowers the run's autonomy
   one step. Is the tier right?
2. **Parallel.** Tickets that change the same files run one after the other.
3. **Plan swap.** Check another team's plan against the five **Plan review** checks; tell them what you
   would change. Put one fix from their feedback into your planning prompt.
4. When all five checks pass, click **Approve and start**.

## Stage III: Implementation

### Budgets and what a run may never do

Before you leave a run alone:

1. `run-types.yaml`, entry `implement-ticket`: check `budget` (`maxAiCredits`, `timeoutMinutes`, about
   30), `maxPatchLines` and `protectedPaths`.
2. `budgets.yaml`: set `maxParallelRuns` to what your laptop handles.

### Improve the run prompt

Copy the newest `prompts/implement-ticket/vN.md` to the next number, add one line per gap, and set
`defaultPromptVersion` in `run-types.yaml` to it. Keep the sections `## Goal`, `## Constraints`,
`## Definition of done`, `## When blocked`. Example: `Add no packages: every package must be approved
first.`

### Watch the run

Open **III Implementation** and the run. Read top to bottom:

| Section | Look for |
| --- | --- |
| **How it stopped** | Finished, or why not |
| **Checks** | Build, tests, hidden scenarios, patch guard |
| **Open questions** | Where the agent was unsure |
| **Patch** | The change itself |

When the checks pass, the factory pushes `factory/<ticket>-<run>` and opens a pull request. Find the
push in the **Audit log**.

**Second run of the day:** the heating-schedule refactoring of
[7](07-bug-and-refactoring.md#refactoring-the-heating-schedule), as run type `add-tests` only (tests, no
production code). The refactoring itself follows in the [refactoring lab](11-refactoring-lab.md).

## Stage IV: Review

1. Open **IV Review** and the pull request. Risky changes come first. Mark each file **Viewed**.
2. **Option B:** did the pull request change an existing test or `HeatingDemand.feature`? A changed
   expected value is a red flag: post it as a finding and do not merge.
3. Click **Run AI review**. Accept or dismiss each finding, then **Post … accepted finding(s)**.
4. When the **build** check is green, merge **on GitHub** yourself. The factory never merges.

## Done when

- [ ] Every task named files, scenario and unit tests, and had a size and a risk tier.
- [ ] One fix from the plan swap is in your planning prompt.
- [ ] The run had a budget and its own branch; the pull request is merged and `main` is green.
- [ ] Option B: no existing test or scenario changed, or you posted a finding.
- [ ] One thing in the plan or pull request you would have done differently.

Next: [7. Bug, refactoring, judgement](07-bug-and-refactoring.md)
