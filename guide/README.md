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
| 1 | [Setup](01-setup.md) | Create your copy of the thermostat, install the factory, connect it with your repository's URL | 30 min |
| 2 | [The thermostat](02-the-thermostat.md) | Get to know the product and its tests | 15 min |
| 3 | [A new feature](03-new-feature.md) | "Boost": from an idea to a merged pull request, every stage | 60–90 min |
| 4 | [Change an existing feature](04-refine-existing-feature.md) | "Adjustable holding band": refine a change to code that exists | 45–60 min |
| 5 | [Bug, refactoring, judgement](05-bug-and-refactoring.md) | The same loop for a bug, a safe refactoring and two tricky tickets | 45–60 min |
| 6 | [Reports and retrospective](06-reports-and-retro.md) | Tech-debt scan, factory retrospective, metrics, reset | 30 min |
| – | [Troubleshooting](troubleshooting.md) | When something does not work | – |

Each exercise creates the GitHub issues it needs at its start, with one `gh issue create` command
per issue. Each exercise ends with a **Done when** list. Check it before you move on.
