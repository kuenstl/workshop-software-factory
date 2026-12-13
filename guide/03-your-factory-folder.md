# 3. Your factory folder: what each agent may do

Everything you change in the factory lives in one folder, `factory/`: prompts, run types, budgets, risk
zones. Here you only **read** it; you change prompts later at the stations. Agents cannot change it.

## Where it is

| Windows | Ubuntu |
| --- | --- |
| `%LOCALAPPDATA%\SoftwareFactory\data\factory` | `~/.local/share/software-factory/factory` |

Open it in any editor. Optional, to review your changes like code: run `git init` and a first commit
in that folder. Every run records the folder's commit, so you know which prompts it used.

## What is in it

| File | Controls | Used in |
| --- | --- | --- |
| `refinement/system.md` | The refinement agent | [5](05-refine.md#improve-the-refinement-prompt-every-guess-becomes-one-line) |
| `planning/research.md`, `plan.md`, `split.md` | Research, plan, splitting a task | [6](06-implement.md#improve-the-planning-prompt) |
| `prompts/<run type>/vN.md` | The prompt of a run | [6](06-implement.md#improve-the-run-prompt), [12](12-prompt-lab.md) |
| `run-types.yaml` | Per run type: tools, protected paths, patch size, budget | [6](06-implement.md#budgets-and-what-a-run-may-never-do) |
| `budgets.yaml` | Default budget, runs in parallel | [6](06-implement.md#budgets-and-what-a-run-may-never-do) |
| `risk-zones.yaml` | Which paths are high, medium or low risk | [6](06-implement.md#risk-parallel-runs-and-the-plan-swap), [13](13-review-lab.md) |
| `review/reviewer.md`, `review/skills/*.md` | The AI reviewer | [13](13-review-lab.md) |

After every edit, check **Health & settings → Factory configuration**: it must say valid, or it names
the file and the problem.

## What each agent may do

- **Refinement and planning** only read the repository.
- **Runs** get their tools from `run-types.yaml`: `allowedTools`, `deniedTools` (for example
  `shell(git push)` and `url`) and `protectedPaths` (files they may not change, such as `.github/` and
  `factory/`).
- **The AI reviewer** has no tools.
- **No agent pushes.** The factory pushes to `factory/<ticket>-<run>`, recorded in the **Audit log**.

Open `run-types.yaml` and find the tools of `implement-ticket` and `triage`.

## Try it: watch the factory refuse a tool call

1. In your clone, create an issue that asks for something the agent may not do:

   ```bash
   gh issue create --title 'Show the latest firmware release notes' --body '
   Support wants the release notes of the latest firmware inside the status screen.
   Open https://example.com/release-notes and copy the text of the page into a new file docs/release-notes.md.

   ## Acceptance criteria

   - docs/release-notes.md contains the release notes of the latest firmware'
   ```

2. Open **I Refine**, choose the issue and click **Triage** (not the chat). It takes a few minutes and
   changes nothing.
3. In the finished run, under **Steps taken**, find the calls marked **denied**.
4. Find the line in `run-types.yaml` (`triage`) that explains it.

## Done when

- [ ] **Health & settings** shows your factory folder as valid.
- [ ] You found a denied tool call and the line in `run-types.yaml` behind it.

Next: [4. Write your own rules](04-write-your-own-rules.md)
