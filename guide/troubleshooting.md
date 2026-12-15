# Troubleshooting

| Symptom | Fix |
| --- | --- |
| Wizard: **Git was not found** | Install Git for Windows, then **Check git again**. |
| Wizard does not accept the address | Paste it as the browser shows it: `https://github.com/<owner>/thermostat-<your-name>`. |
| Wizard: agent "Not found" | Install the CLI and sign in (`copilot` then `/login`, or `claude auth login`), then **Look for the tools again**. Still not found: restart the app. |
| Wizard: `github-token` missing | Run `gh auth login`, then **Getting started → Run setup again**. |
| No tickets, or a new issue does not show | Wait a moment. Check that Issues are on (**Settings → General → Features**) and that **Health & settings** shows the right repository. |
| `gh issue create` fails | Run it inside your clone. Label `bug` not found: `gh label create bug`. Not signed in: `gh auth login`. |
| **Check against today's code** errors | `main` does not build. Run `dotnet test` in your clone and fix `main`. |
| **Approve and start** did not start a run | The plan page says why. Fix it, then **Start run**. |
| A run stopped | Read **How it stopped** and **Open questions**, then **Steps taken**. |
| **Use this template** is missing | Ask the trainer. |
| Cannot pick your company organization as owner | Use your personal account, or ask your GitHub admin. |
| Pull request has no **build** check | Enable the workflows in the repository's **Actions** tab. Blocked by your organization: ask your GitHub admin. |
| Factory configuration invalid | **Health & settings** names the file. Run prompts need `## Goal`, `## Constraints`, `## Definition of done`, `## When blocked`; YAML must stay valid. Undo your last edit. |
| Cannot find `factory/` | See [3](03-your-factory-folder.md#where-it-is). |
| Prompt lab: version missing | Only `implement-ticket` has several. Copy `v1.md` to `v2.md`. |
| Prompt lab: no plan listed | Approve a plan in **II Plan** first. |
| `dotnet stryker` fails | Run it from `tests/Acme.Thermostat.Tests`, after installing it in the root ([11](11-refactoring-lab.md#b-stryker-do-the-tests-notice-a-broken-line)). Needs nuget.org. |
| FsCheck not found | Add the two package lines of [11](11-refactoring-lab.md#c-fscheck-new-equals-old). |
| Review board misses your pull request | Its branch must start with `factory/`. |
| Anything else | **Health & settings**, then the factory's docs: [desktop app and server](https://github.com/kuenstl/software-factory/blob/main/docs/desktop-and-server.md), [agents](https://github.com/kuenstl/software-factory/blob/main/docs/copilot-executor.md). |
