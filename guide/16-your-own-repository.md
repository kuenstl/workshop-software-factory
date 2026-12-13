# 16. Your own repository and your own features

You learned the loop on the thermostat. Now you use it on your own product. Keep your thermostat copy
as a sandbox: you can connect the factory to another repository and back at any time.

## Is your repository ready?

| Check | Why |
| --- | --- |
| It is on **GitHub**, with **Issues** switched on | The factory reads tickets from the repository's issues (GitHub Issues is the workshop's tracker) |
| A workflow in **Actions** builds and tests every pull request | The factory reads the CI result of each pull request from GitHub Actions |
| `dotnet test` passes on `main` | **Check against today's code** and every run start from `main`; a red `main` stops them |
| `AGENTS.md` in the repository root | Every agent reads it: build and test commands, where code and tests live, "never delete or weaken a test". Copy the [thermostat's](https://github.com/kuenstl/thermostat-demo/blob/main/AGENTS.md) and adapt it |
| You may lose the checkout | Agent code runs under your account; use a repository and a machine where a mistake is cheap |
| The tests are .NET | The run types use `dotnet test` as the definition of done. For another stack change `testCommand` in [`run-types.yaml`](03-your-factory-folder.md#what-is-in-it); the factory writes step definitions only for C# with xUnit |

You do **not** have to add Reqnroll first. For the hidden scenarios, the factory writes the step
definitions itself, and the pull request carries them with the feature files, in a new project
`tests/Acceptance` if your repository has none. If your tests already use Reqnroll, see
[Hidden scenarios with Reqnroll](https://github.com/kuenstl/software-factory/blob/main/docs/reqnroll-scenarios.md).

## Connect it

1. Sign in once: `gh auth login`. The factory takes its GitHub access from this sign-in.
2. In the factory open **Getting started → Run setup again**.
3. Paste your repository's address, `https://github.com/<owner>/<repository>`, and finish the wizard as
   in [2. Setup](02-setup.md#3-connect-the-factory-to-your-repository).
4. Your tickets get keys from the repository name: for `Webshop` issue 42 it is `WEBSHOP-42`. The
   factory drops the tickets of the earlier repository from its lists; their runs stay in the history.

Working with Jira and Bitbucket instead? The wizard offers it under **Use other systems**; the steps,
tokens and limits are in the factory's
[desktop app and server guide](https://github.com/kuenstl/software-factory/blob/main/docs/desktop-and-server.md).

## Adapt the factory to your code

In your [factory folder](03-your-factory-folder.md):

- `risk-zones.yaml`: replace the thermostat's paths. What can silently produce bad data or hurt a
  customer is **high**.
- `run-types.yaml`: `protectedPaths` (files the agent may never change, such as build settings and CI),
  `maxPatchLines`, budgets.
- `skills/csharp-conventions.md`: your team's conventions, as the agent should follow them.

## Pick three first tickets

Take real work, small enough to review in one sitting:

1. **A small feature** with clear rules. Start with **I Refine → New feature** and describe the idea in
   your words, or write the issue first with an **Acceptance criteria** list.
2. **A bug** that you can reproduce. Label the issue **bug**; the factory then uses `fix-bug`, which
   needs a failing test first.
3. **A refactoring** of a class with few tests: pin it first ([11](11-refactoring-lab.md)).

Not yet: schema changes, security fixes, anything you could not review on your own.

## Done when

- [ ] The factory shows your repository, and **Health & settings** is green.
- [ ] One real ticket of yours has an approved spec in GitHub Issues.
- [ ] You can name the first thing you would change in `AGENTS.md` or `factory/` after a real run.

Back to the [guide](README.md).
