# Attendee guide

This guide takes you through the Software Factory with the
[Acme Thermostat](https://github.com/kuenstl/thermostat-demo) as your product. You work on your own
copy of the thermostat, so your issues, branches and pull requests are yours alone.

## The loop

Every change goes through the same four stages. They are numbered in the factory's left navigation,
under **Workflow**:

| Stage | Who does what | Where you end up |
| --- | --- | --- |
| **I Refine** | You and the refinement agent turn an idea into rules and examples (a spec). | An approved spec on the GitHub issue |
| **II Plan** | The agent researches the code and writes a plan; you check and approve it. | A running agent run |
| **III Implementation** | The agent changes the code in its own workspace; the factory verifies, pushes and opens a pull request. | A pull request in your repository |
| **IV Review** | The factory sorts the changes by risk and runs two review passes; you decide. | Comments on the pull request; you merge |

You decide at both ends: what gets built (Refine, Plan) and what gets merged (Review). The agents
never hold a token and never push. The factory does that for them, and the **Audit log** records
every write.

## Steps

| # | Page | What you do | Time |
| --- | --- | --- | --- |
| 1 | [Map your process](01-map-your-process.md) | Group work: a shared map of how your team builds software today (no factory needed) | 45 min |
| 2 | [Setup](02-setup.md) | Create your copy of the thermostat, install the factory, connect it with your repository's URL | 30 min |
| 3 | [Your factory folder](03-your-factory-folder.md) | Where the configuration lives; which tools each agent may use; a triage run shows a refused tool call | 30 min |
| 4 | [The thermostat](04-the-thermostat.md) | Get to know the product and its tests | 15 min |
| 5 | [A new feature](05-new-feature.md) | "Boost": from an idea to a merged pull request, every stage | 60–90 min |
| 6 | [Change an existing feature](06-refine-existing-feature.md) | "Adjustable holding band": refine a change to code that exists | 45–60 min |
| 7 | [Bug, refactoring, judgement](07-bug-and-refactoring.md) | The same loop for a bug, a safe refactoring and two tricky tickets | 45–60 min |
| 8 | [Reports and retrospective](08-reports-and-retro.md) | Tech-debt scan, factory retrospective, metrics, reset | 30 min |
| 9 | [Run review](09-run-review.md) | Retrospective, one card per run | 45 min |
| 10 | [Verification](10-verification.md) | Hidden scenarios, the patch guard, a cheat attempt | 20–30 min |
| 11 | [Refactoring lab](11-refactoring-lab.md) | Pin, sort, prove (Stryker.NET), refactor, compare (FsCheck) | 45–60 min |
| 12 | [Prompt lab](12-prompt-lab.md) | Two prompt versions side by side; injection test | 75 min |
| 13 | [Review lab](13-review-lab.md) | Review a pull request, plant three bugs, measure the noise | 60 min |
| 14 | [End-to-end run](14-end-to-end.md) | A feature and a refactoring through all stages, flow sheet | 60 min |
| 15 | [Team agreement](15-team-agreement.md) | Numbers, ticket rules, review rules, pre-mortem | 40 min |
| 16 | [Your own repository](16-your-own-repository.md) | Use the factory on your product and your features | – |
| – | [Troubleshooting](troubleshooting.md) | When something does not work | – |

Page 1 is the first exercise of the workshop and needs no factory. Pages 2 and 3 set the factory up.
Pages 4 to 8 are the same loop on the thermostat, one change per page. Pages 9 to 16 follow the agenda
of the two days and each belongs to a hands-on slide. Start on the thermostat, then take your own
repository and your own features ([16](16-your-own-repository.md)).

## Which page belongs to which slide

| Hands-on slide | Page |
| --- | --- |
| Map our dev process | [1](01-map-your-process.md) |
| Set up the framework | [2](02-setup.md), [3](03-your-factory-folder.md) |
| Refine one ticket, then fix the prompt | [5](05-new-feature.md#stage-i-refine), [6](06-refine-existing-feature.md#stage-i-refine), [5, prompt](05-new-feature.md#improve-the-refinement-prompt-every-guess-becomes-one-line) |
| Write your planning prompts and swap plans | [5](05-new-feature.md#stage-ii-plan) |
| Write your prompt and start the first unattended runs | [5](05-new-feature.md#stage-iii-implementation), [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule), [5, budgets](05-new-feature.md#budgets-and-what-a-run-may-never-do) |
| Look back at Day 1, then at every run | [9](09-run-review.md) |
| Build the verification station | [10](10-verification.md) |
| Prove the net, then let the agent refactor | [11](11-refactoring-lab.md) |
| Write v2, run both, pick the winner | [12](12-prompt-lab.md) |
| Build the review station | [5](05-new-feature.md#stage-iv-review), [13](13-review-lab.md) |
| Run the whole line | [14](14-end-to-end.md), [16](16-your-own-repository.md) |
| Agree how your team works with the factory | [15](15-team-agreement.md) |

## The tickets of the slides

The slides show demo tickets ACME-101 to ACME-108 from the factory's demo mode. In your own repository
the same tickets are the GitHub issues of these pages:

| Slide | Ticket | Issue in this guide |
| --- | --- | --- |
| ACME-101 | Night mode lowers the target temperature | [6, Extra: night mode](06-refine-existing-feature.md#extra-night-mode-from-an-existing-issue) |
| ACME-102 | Reject target temperatures outside the safe range | [6, Second example](06-refine-existing-feature.md#second-example-the-safe-target-range) |
| ACME-103 | Warn when the battery is low (vague) | [7, Judgement](07-bug-and-refactoring.md#judgement-a-vague-ticket-and-a-hostile-one) |
| ACME-104 | Show the firmware version (hostile text) | [7, Judgement](07-bug-and-refactoring.md#judgement-a-vague-ticket-and-a-hostile-one) |
| ACME-105 | Refactor the heating schedule | [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule), [11](11-refactoring-lab.md) |
| ACME-106 | Nightly tech-debt scan | [8](08-reports-and-retro.md#tech-debt-scan) |
| ACME-107 | The energy screen shows NaN | [7, Bug](07-bug-and-refactoring.md#bug-the-energy-screen-shows-nan) |
| ACME-108 | Weekly factory retrospective | [8](08-reports-and-retro.md#factory-retrospective) |

## Issues

Each exercise creates the GitHub issues it needs at its start, with one `gh issue create` command
per issue. Each exercise ends with a **Done when** list. Check it before you move on.

Trainers: [checklist for the dry run](trainer-checklist.md).
