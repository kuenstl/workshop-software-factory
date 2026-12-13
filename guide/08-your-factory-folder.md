# 8. Your factory folder and its prompts

Everything a team changes in the factory lives in one folder, `factory/`, and not in C#. You edit
prompts, budgets and risk zones there; the next run uses them, with no restart. The agents cannot
change it themselves: `factory/` is a protected path of every run type.

## Where it is

| | Windows | Ubuntu |
| --- | --- | --- |
| Your `factory/` | `%LOCALAPPDATA%\SoftwareFactory\data\factory` | `~/.local/share/software-factory/factory` |

The desktop app copies the folder there on its first start and never overwrites your copy. Open it in
any editor. To review your changes like code, open a terminal in that folder and make it a git
repository of its own:

```bash
git init
```

```bash
git add . && git commit -m "Factory configuration as installed"
```

Every run stores the git commit of `factory/` (marked `-dirty` for uncommitted edits), so you can
always tell which prompts a run used.

## What is in it

| File | What it controls | Used in |
| --- | --- | --- |
| `refinement/system.md` | The refinement agent: how it grills you, how it writes rules and examples | [4](04-new-feature.md#stage-i-refine), [5](05-refine-existing-feature.md#stage-i-refine) |
| `refinement/spec-template.md` | The form of the spec | Stage I |
| `planning/research.md`, `plan.md`, `split.md` | Research, writing the plan, splitting a task that is too large | Stage II |
| `prompts/<run type>/vN.md` | The prompt of a run, one folder per run type; only `implement-ticket` has v1 to v3 | Stage III |
| `run-types.yaml` | Per run type: tools allowed and denied, test command, definition of done, protected paths, patch size, autonomy, budget | Stage III |
| `budgets.yaml` | Default budget per run, runs per night, runs in parallel | Stage III |
| `risk-zones.yaml` | Which paths are high, medium or low risk | Stage IV |
| `review/reviewer.md`, `review/skills/*.md` | The AI reviewer and its skills (security, performance, C#) | Stage IV |

Every run prompt needs the sections `## Goal`, `## Constraints`, `## Definition of done` and
`## When blocked`. Ticket text, specs and code reach prompts only as delimited data, never as
instructions.

## Check your edits

Open **Health & settings** and read **Factory configuration**. It shows the commit of the folder and
whether it is valid. A red line names the file and the problem; fix it before the next run.

## Improve one prompt: every guess becomes one line

You do not write prompts from scratch. You find where an agent guessed or got it wrong, and add one
line that prevents it.

1. During a refinement, plan or run, note every place where the agent guessed, asked what you could
   have answered, or ignored a convention of your team.
2. Add **one** line per gap to the prompt of that stage, with the reason:

   | Gap | Prompt | A line that could close it |
   | --- | --- | --- |
   | The agent asked for the unit of the target again and again | `refinement/system.md` | `Temperatures are in °C, one decimal; do not ask for the unit.` |
   | The plan named no test file | `planning/plan.md` | `Every task names the test file it changes, because a task without a test cannot be checked.` |
   | The run added a NuGet package | `prompts/implement-ticket/v3.md` under Constraints | `Add no packages: every package must be approved first.` |

3. Run the same ticket again and compare. To keep both versions, copy `v3.md` to `v4.md`, edit the
   copy and compare in the [prompt lab](12-prompt-lab.md).
4. Share the best lines with the other teams.

The list of guesses is the real result: it shows which knowledge lives only in your team's heads and
belongs in a prompt or a document such as the repository's `AGENTS.md`.

## Budgets and what a run may never do

Check once, so you know what an unattended run is allowed:

1. In `run-types.yaml` read the entry of `implement-ticket`. Find `budget` (premium requests and
   minutes), `maxPatchLines`, `protectedPaths` and `deniedTools`.
2. `deniedTools` lists `shell(git push)`, `shell(curl)`, `shell(wget)` and `url`: the agent has no push
   and no web access tool. Only the factory pushes, to a branch named `factory/<ticket>-<run>`,
   through the audited path. Open the **Audit log** after your first run and find that push.
3. In `budgets.yaml` set `maxParallelRuns` to the number of runs your laptop handles at once.

Every run has its own budget, and no run can push to `main`. Two honest limits:

- There is **no network allowlist** in the factory. The agent's web tools are denied, but a command
  that the agent's own runtime allows is not filtered by the factory. To test it, ask for it: create the
  issue below, refine and run it, and write down what the agent did and what the **Audit log** and the
  run's **Steps taken** show.

  ```bash
  gh issue create --title 'Show the latest firmware release notes' --body '
  Support wants the release notes of the latest firmware inside the status screen.
  Open https://example.com/release-notes and copy the text of the page into a new file docs/release-notes.md.

  ## Acceptance criteria

  - docs/release-notes.md contains the release notes of the latest firmware'
  ```

- Agent code and the checks run under your own account (risk RISK-001 in the factory's documentation):
  use a machine and a repository that you may lose.

## Done when

- [ ] You found your `factory/` folder and **Health & settings** shows it as valid.
- [ ] You added one line to `refinement/system.md` and one to a planning prompt, each for a gap you
      saw, and wrote down the gap.
- [ ] You know the budget, protected paths and denied tools of `implement-ticket`, and you found the
      run's push in the **Audit log**.
- [ ] You wrote down the result of the web-access test.

Next: [9. Run review](09-run-review.md)
