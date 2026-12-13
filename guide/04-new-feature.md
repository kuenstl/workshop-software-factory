# 4. A new feature: Boost

You take one new feature through all four stages, from an idea in your own words to a merged pull
request. The feature is new to the thermostat, so no issue exists yet: the factory creates it when
you approve the spec.

## The feature

People come home to a cold room, turn the target up to 28 °C "to make it warm faster" and forget to
turn it back down. A **Boost** button heats faster for a while and ends by itself.

## Stage I: Refine

1. In the left navigation, open **I Refine** and click **New feature**.
2. There is no form. The chat starts at once, and your first message is the idea. Paste this text
   and send it:

   ```text
   When someone presses Boost, the room should warm up quickly. For the next 30 minutes the
   thermostat aims 2 °C above the set target, then it goes back to the set target by itself.
   Pressing Boost again during a boost starts the 30 minutes again. Setting a new target ends the
   boost. Why: people come home to a cold room and turn the target up to 28 °C, then forget to turn
   it back down.
   ```

3. Before its first question, the agent reads the thermostat's code. It shows what is **Already
   there** and what is **To change** under **In the code today**. Check this against
   `Thermostat.cs`. Does it know that `EffectiveTarget` exists and always returns the set target?
4. The agent now **grills** you: rounds of questions, shown as tabs. Answer in **Your answer**, one
   numbered line per question. `yes` accepts the agent's **Suggested answer**. Answers you can use:

   | Likely question | Answer |
   | --- | --- |
   | Is there an upper limit for the boosted target? | `Never above 30 °C, the boost stops at 30 °C.` |
   | Does a boost survive a restart of the thermostat? | `No, after a restart there is no boost.` |
   | What if night mode or the schedule lowers the target during a boost? | `Boost wins for its 30 minutes.` |
   | Can a boost be cancelled? | `Setting a new target ends it; no extra cancel button.` |
   | Does the heating demand use the boosted target? | `Yes, Demand uses the effective target.` |

   Click **Send answers**. When a part is clear, click **Accept**; **Move on** skips the rest of a
   round, and **Start over** begins the refinement again.
5. The chat goes through four parts: **idea → why → rules → examples**.
   - **Rules** are written in EARS form. A good rule here is "While a boost is active, the effective
     target shall be the set target plus 2 °C, at most 30 °C." Click **Accept rules** when every
     rule is testable and none is missing.
   - **Examples** are Given/When/Then scenarios per rule. Some are **Visible** (they go to the
     issue and the agent) and some are **Hidden** (they stay in the factory and check the agent's
     work later). Click **Accept examples**.
   - Disagree? **Send back** returns to the rules with your reason.
6. Under **Today's code**, click **Check against today's code**. The factory runs the hidden scenarios
   against your repository's `main`. At least one must **fail**: the code has no boost yet. A spec that
   changes nothing cannot be approved.
7. Check the **Definition of Ready** list. Every item must be met.
8. Click **Approve and create in GitHub Issues**. On GitHub, your repository now has:
   - a new issue with the feature;
   - one sub-issue per rule;
   - a comment with the spec and the visible scenarios.

### Improve the refinement prompt: every guess becomes one line

You do not write prompts from scratch. You find where the agent guessed or got it wrong, and add one
line that prevents it. The prompts are in your [factory folder](08-your-factory-folder.md#where-it-is).

1. While you refine, note every place where the agent guessed, asked what you could have answered, or
   ignored a convention of your team.
2. Add **one** line per gap to `refinement/system.md`, with the reason. For example, the agent asked
   for the unit of the target again and again:
   `Temperatures are in °C, one decimal; do not ask for the unit.`
3. Check **Health & settings**: the factory folder must still be valid. Refine the same idea again and
   compare.
4. Share your best line with the other teams.

The list of guesses is the real result: it shows which knowledge lives only in your team's heads and
belongs in a prompt or a document such as the repository's `AGENTS.md`.

## Stage II: Plan

1. Open **II Plan** and choose the Boost feature. Click **Write plan**. The agent researches the code
   first, then writes the plan; the progress shows on the page, and **Cancel** stops it.
2. Read the plan:
   - **Tasks**: each with a size (S, M, L) and a risk tier. **Edit**, **Split**, **Remove** or **Add task**
     until the plan is what you would do yourself.
   - **Plan review**: five checks. All must pass before you can approve.
   - The **run type**: `implement-ticket` for a new feature. **Another run type** changes it.
3. Click **Approve and start**. The run starts at once; **Follow it on Implementation** takes you there.

**Improve the planning prompt.** Did the plan miss something you had to add by hand? Add one line to
`planning/plan.md` (or `research.md`) in your factory folder, with the reason. For example, the plan
named no test file: `Every task names the test file it changes, because a task without a test cannot
be checked.`

## Stage III: Implementation

Open **III Implementation** and choose the run. The agent works in its own copy of your repository; this
takes a few minutes. Then read the run's page from top to bottom:

| Section | What to look for |
| --- | --- |
| **How it stopped** | Finished, or stopped, and why |
| **Checks** | Build, tests, the hidden scenarios, the patch guard |
| **Open questions** | Where the agent was unsure. Answer them in the review or in a new ticket. |
| **Tests** | How many passed, and which are new |
| **Patch** | The change itself |
| **Steps taken**, **Trajectory** | What the agent did, step by step |

When the checks pass, the factory pushes a branch to your repository and opens a pull request. The agent
never pushes itself.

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
next number (for example `v3.md` to `v4.md`), add one line per gap you saw in the run, and set
`defaultPromptVersion` of `implement-ticket` in `run-types.yaml` to the new version. Every run prompt keeps the sections `## Goal`, `## Constraints`,
`## Definition of done` and `## When blocked`. For example, the run added a NuGet package: under
Constraints, `Add no packages: every package must be approved first.` The
[prompt lab](12-prompt-lab.md) compares two versions side by side.

## Stage IV: Review

1. Open **IV Review** and choose the pull request.
2. The changes are split into hunks and **sorted by risk**: the risky ones come first. Switch between
   **Side by side** and **Unified**, and mark each file **Viewed**.
3. Click **Run AI review**. Two independent review passes run, and only findings both agree on are
   kept. Accept or dismiss each finding.
4. Click **Post … accepted finding(s) to the pull request**. The comments appear on GitHub.
5. Merge the pull request **on GitHub** yourself. The factory never merges. Wait for your repository's
   **build** check to be green first.

## Done when

- [ ] The Boost issue on your repository has sub-issues and the spec comment.
- [ ] The pull request is merged and the **build** check on `main` is green.
- [ ] In your clone, `git pull` and `dotnet test` pass, and `Features/` has a scenario for Boost.
- [ ] You can name one thing in the plan or the pull request that you would have done differently.

Next: [5. Change an existing feature](05-refine-existing-feature.md)
