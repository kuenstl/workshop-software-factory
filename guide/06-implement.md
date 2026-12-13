# 6. Implement: plan, run, review

You take the ticket you refined in [5. Refine](05-refine.md) from the approved spec to a merged pull
request: **II Plan**, **III Implementation** and **IV Review**. The steps are the same for a new idea
(Boost) and for a change to an existing feature (the holding band); where they differ, this page says
so.

| Slide | Section |
| --- | --- |
| Plan your ticket and check every task | [Stage II: Plan](#stage-ii-plan) |
| Tag the risk, swap plans, then approve | [Risk, parallel runs and the plan swap](#risk-parallel-runs-and-the-plan-swap) |
| Write your prompt and start the first unattended runs | [Stage III: Implementation](#stage-iii-implementation) |
| Build the review station | [Stage IV: Review](#stage-iv-review) |

## Stage II: Plan

1. Open **II Plan** and choose your ticket. Click **Write plan**. The agent researches the code first,
   then writes the plan; the progress shows on the page, and **Cancel** stops it.
2. Check every task of the plan:
   - Does it name the **files** it changes?
   - Does it name the **scenario** of the spec it makes pass?
   - Does it name its **unit tests**?
   - Its **size** (S, M, L): split an L with **Split** until each task is something you would do in one
     sitting.

   **Edit**, **Split**, **Remove** or **Add task** until the plan is what you would do yourself.
3. Check the **run type**: `implement-ticket` for a feature, chosen from the issue. **Another run type**
   changes it.

Do not approve yet: **Approve and start** starts the run at once.

### Improve the planning prompt

Did the plan miss something you had to add by hand? Add one line to `planning/plan.md` (or
`research.md`) in your factory folder, with the reason. For example, the plan named no test file:
`Every task names the test file it changes, because a task without a test cannot be checked.`

## Risk, parallel runs and the plan swap

1. **Risk.** Every task has a risk tier, from the paths in `risk-zones.yaml`. A task in a high zone
   lowers the autonomy of the run by one step. Is the tier right for what the task touches?
2. **Parallel runs.** Lay the file lists of your tickets side by side. Tickets that change the same
   files run one after the other, not in parallel.
3. **Plan swap.** Swap plans with another team. Check their plan against **Plan review**, the five
   checks on the plan page, and tell them what you would change.
4. Write one fix from their feedback into your planning prompt (see above).
5. Fix your plan. When all five checks pass, click **Approve and start**. The run starts at once;
   **Follow it on Implementation** takes you there.

## Stage III: Implementation

### Budgets and what a run may never do

Before you leave a run alone, check what it is allowed:

1. In `run-types.yaml` read the entry of `implement-ticket`: `budget` (`maxAiCredits` and
   `timeoutMinutes`), `maxPatchLines` and `protectedPaths`. Set `timeoutMinutes` so that a run ends
   within about 30 minutes.
2. In `budgets.yaml` set `maxParallelRuns` to the number of runs your laptop handles at once.
3. After the run, open the **Audit log** and find the push of its branch `factory/<ticket>-<run>`: only
   the factory pushes, and never to `main`.

### Improve the run prompt

The prompt of a run is `prompts/implement-ticket/vN.md`. To change it, copy the newest version to the
next number (for example `v3.md` to `v4.md`), add one line per gap you expect or saw, and set
`defaultPromptVersion` of `implement-ticket` in `run-types.yaml` to the new version. Every run prompt
keeps the sections `## Goal`, `## Constraints`, `## Definition of done` and `## When blocked`. For
example, a run added a NuGet package: under Constraints, `Add no packages: every package must be
approved first.` The [prompt lab](12-prompt-lab.md) compares two versions side by side.

### Watch the run

Open **III Implementation** and choose the run. The agent works in its own copy of your repository;
this takes a few minutes. Watch one run live, then read its page from top to bottom:

| Section | What to look for |
| --- | --- |
| **How it stopped** | Finished, or stopped, and why |
| **Checks** | Build, tests, the hidden scenarios, the patch guard |
| **Open questions** | Where the agent was unsure. Answer them in the review or in a new ticket. |
| **Tests** | How many passed, and which are new |
| **Patch** | The change itself |
| **Steps taken**, **Trajectory** | What the agent did, step by step |

When the checks pass, the factory pushes a branch to your repository and opens a pull request. The
agent never pushes itself.

**The second run of the day.** On the slide the team starts two unattended runs: this feature, and the
heating-schedule refactoring of [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule) as
`add-tests` only, so the agent writes characterisation tests and changes no production code. The
refactoring itself follows in the [refactoring lab](11-refactoring-lab.md). Check that every run has a
budget and its own branch.

## Stage IV: Review

1. Open **IV Review** and choose the pull request.
2. The changes are split into hunks and **sorted by risk**: the risky ones come first. Switch between
   **Side by side** and **Unified**, and mark each file **Viewed**.
3. **Existing feature (option B): did the pull request change an existing test or scenario?** Open
   `HeatingDemand.feature` and the `*Tests.cs` files in the diff. A changed expected value of an old
   test is a red flag, because the thermostat's `AGENTS.md` forbids weakening a test. If it happened,
   post it as a finding and do not merge.
4. Click **Run AI review**. Two independent review passes run, and only findings both agree on are
   kept. Accept or dismiss each finding.
5. Click **Post … accepted finding(s) to the pull request**. The comments appear on GitHub.
6. Merge the pull request **on GitHub** yourself. The factory never merges. Wait for your repository's
   **build** check to be green first.

The [review lab](13-review-lab.md) tunes this station: review prompts, noise rate and planted bugs.

## Done when

- [ ] Every task of your plan named its files, its scenario and its unit tests, and had a size and a
      risk tier.
- [ ] Another team reviewed your plan, and one fix went into your planning prompt.
- [ ] The run had a budget, ran on its own branch `factory/<ticket>-<run>`, and the factory opened the
      pull request.
- [ ] The pull request is merged and the **build** check on `main` is green.
- [ ] In your clone, `git pull` and `dotnet test` pass, and `Features/` has a scenario for your rules.
- [ ] Option B: the pull request changes no existing test or scenario, or you posted a finding about
      it; the old `HeatingDemand.feature` scenarios still run unchanged.
- [ ] You can name one thing in the plan or the pull request that you would have done differently.

Next: [7. Bug, refactoring, judgement](07-bug-and-refactoring.md)
