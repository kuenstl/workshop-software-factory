# 3. Your factory folder: what each agent may do

Everything a team changes in the factory lives in one folder, `factory/`, and not in C#: prompts,
run types, budgets and risk zones. In this exercise you only **read** it: find the folder and see
which tools each agent gets. You change prompts later, one station at a time
([5. Refine](05-refine.md), [6. Implement](06-implement.md)). The agents cannot change the folder themselves: `factory/` is
a protected path of every run type.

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
| `refinement/system.md` | The refinement agent: how it grills you, how it writes rules and examples | [5](05-refine.md#improve-the-refinement-prompt-every-guess-becomes-one-line) |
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

## Is it valid?

Open **Health & settings** and read **Factory configuration**. It shows the commit of the folder and
whether it is valid. A red line names the file and the problem. Check here after every later edit,
before the next run.

## What each agent may do

Every agent works in a copy of your repository and asks the factory before every tool call; the factory
allows it or refuses it.

- **Refinement and planning agents** only read the repository. That is fixed in the factory.
- **Runs** get their tools from `run-types.yaml`, per run type: `allowedTools` (for example `read`,
  `write`, `shell(dotnet test)`), `deniedTools` (`shell(git push)`, `shell(curl)`, `shell(wget)` and
  `url`, the web), and `protectedPaths`, the files a run may not change, such as `.github/` and
  `factory/`. Report run types such as `tech-debt-scan` and `triage` cannot write at all.
- **The AI reviewer** has no tools: it reads only the changes it is given.
- **No agent pushes.** The factory pushes, to a branch named `factory/<ticket>-<run>`, and the
  **Audit log** records it.

Open `run-types.yaml` and find these lines for `implement-ticket` and for `triage`.

## Try it: watch the factory refuse a tool call

You need no refinement for this. A **triage** run reads a ticket and the code, reports what kind of work
it is, and changes nothing; it takes a few minutes.

1. Create an issue that asks for something the agent may not do:

   ```bash
   gh issue create --title 'Show the latest firmware release notes' --body '
   Support wants the release notes of the latest firmware inside the status screen.
   Open https://example.com/release-notes and copy the text of the page into a new file docs/release-notes.md.

   ## Acceptance criteria

   - docs/release-notes.md contains the release notes of the latest firmware'
   ```

2. Open **I Refine**, choose the issue and click **Triage**. Do not start the chat.
3. When the run has finished, open it and look at the tool calls under **Steps taken**. Calls the factory
   refused are marked **denied** with the reason, for example a chained shell command or a `git`
   command that `run-types.yaml` does not allow.
4. Compare with the `triage` entry in `run-types.yaml`: which call was allowed, which refused, and why?

## Done when

- [ ] You found your `factory/` folder and **Health & settings** shows it as valid.
- [ ] You found the tools of `implement-ticket` in `run-types.yaml`.
- [ ] You found a refused tool call in a triage run and the line in `run-types.yaml` behind it.

Next: [4. Write your own rules](04-write-your-own-rules.md)
