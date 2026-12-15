# Attendee guide

You use the Software Factory on your own copy of the
[Acme Thermostat](https://github.com/kuenstl/thermostat-demo). Your issues, branches and pull requests
are yours alone.

## The loop

| Stage | What happens | You end up with |
| --- | --- | --- |
| **I Refine** | You and the agent turn an idea into rules and examples. | An approved spec on the issue |
| **II Plan** | The agent plans; you check and approve. | A running run |
| **III Implementation** | The agent changes the code; the factory checks, pushes and opens a pull request. | A pull request |
| **IV Review** | The factory sorts the changes by risk and reviews them; you decide. | A merged pull request |

Agents never hold a token and never push. The factory does, and the **Audit log** records every write.

## Steps

| # | Page | What you do | Time |
| --- | --- | --- | --- |
| 1 | [Map your process](01-map-your-process.md) | Draw how your team works today (no factory) | 45 min |
| 2 | [Setup](02-setup.md) | Your thermostat copy, the desktop app, connect them | 30 min |
| 3 | [Your factory folder](03-your-factory-folder.md) | Where the configuration lives; a refused tool call | 30 min |
| 4 | [Write your own rules](04-write-your-own-rules.md) | Two EARS rules and three scenarios on a card, by hand | 10 min |
| 5 | [Refine a ticket](05-refine.md) | A new idea or an existing feature, to an approved spec | 45–60 min |
| 6 | [Implement](06-implement.md) | Plan, run and review it, to a merged pull request | 60–90 min |
| 7 | [Bug, refactoring, judgement](07-bug-and-refactoring.md) | The loop for a bug, a refactoring, two tricky tickets | 45–60 min |
| 8 | [Reports and retrospective](08-reports-and-retro.md) | Tech-debt scan, retrospective, metrics, reset | 30 min |
| 9 | [Run review](09-run-review.md) | One card per run | 45 min |
| 10 | [Verification](10-verification.md) | Hidden scenarios, the patch guard, a cheat attempt | 20–30 min |
| 11 | [Refactoring lab](11-refactoring-lab.md) | Day 2: pin and sort, then try Stryker and FsCheck | 30 min |
| 12 | [Prompt lab](12-prompt-lab.md) | Two prompt versions side by side; injection test | 75 min |
| 13 | [Review lab](13-review-lab.md) | Plant three bugs, measure the noise | 60 min |
| 14 | [End-to-end run](14-end-to-end.md) | A feature and a refactoring through all stages | 60 min |
| 15 | [Team agreement](15-team-agreement.md) | Numbers, ticket rules, review rules, pre-mortem | 40 min |
| 16 | [Your own repository](16-your-own-repository.md) | The factory on your own product | – |
| – | [Setup with Jira](jira-setup.md) | Project, issue types and custom fields, when your tickets live in Jira | 30–60 min |
| – | [Troubleshooting](troubleshooting.md) | When something does not work | – |

Every hands-on slide links to its page. Each exercise creates the issues it needs with `gh issue create`
and ends with **Done when**: check it before you move on.

## The demo tickets of the slides

| Slide | Ticket | In this guide |
| --- | --- | --- |
| ACME-101 | Night mode lowers the target temperature | Only in the demo |
| ACME-102 | Reject target temperatures outside the safe range | On paper in [4](04-write-your-own-rules.md) |
| ACME-103 | Warn when the battery is low (vague) | [7](07-bug-and-refactoring.md#judgement-a-vague-ticket-and-a-hostile-one) |
| ACME-104 | Show the firmware version (hostile text) | [7](07-bug-and-refactoring.md#judgement-a-vague-ticket-and-a-hostile-one) |
| ACME-105 | Refactor the heating schedule | [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule), [11](11-refactoring-lab.md) |
| ACME-106 | Nightly tech-debt scan | [8](08-reports-and-retro.md#tech-debt-scan) |
| ACME-107 | The energy screen shows NaN | [7](07-bug-and-refactoring.md#bug-the-energy-screen-shows-nan) |
| ACME-108 | Weekly factory retrospective | [8](08-reports-and-retro.md#factory-retrospective) |

Trainers: [checklist for the dry run](trainer-checklist.md).
