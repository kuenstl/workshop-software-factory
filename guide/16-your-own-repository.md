# 16. Your own repository and your own features

Use the loop on your own product. Keep your thermostat copy as a sandbox: you can switch back at any time.

## Is your repository ready?

- [ ] On **GitHub**, with **Issues** on.
- [ ] A workflow in **Actions** builds and tests every pull request.
- [ ] `dotnet test` passes on `main`. (Another stack: change `testCommand` in `run-types.yaml`.)
- [ ] An `AGENTS.md` in the root: build and test commands, where code and tests live, "never delete or
      weaken a test". Start from the [thermostat's](https://github.com/kuenstl/thermostat-demo/blob/main/AGENTS.md).
- [ ] A machine where a mistake is cheap: agent code runs under your account.

You do not need Reqnroll: the factory writes the step definitions for the hidden scenarios itself.

## Connect it

1. **Getting started → Run setup again**.
2. Paste `https://github.com/<owner>/<repository>` and finish as in
   [2](02-setup.md#3-connect-the-factory-to-your-repository).

Jira instead of GitHub Issues? Prepare the project, its issue types and custom fields first:
[Setup with Jira](jira-setup.md). Bitbucket and TeamCity: **Use other systems** in the wizard; see the
[desktop app and server guide](https://github.com/kuenstl/software-factory/blob/main/docs/desktop-and-server.md).

## Adapt the factory

In your [factory folder](03-your-factory-folder.md): your paths in `risk-zones.yaml` (what can hurt a
customer is **high**), your `protectedPaths` and budgets in `run-types.yaml`, your conventions in
`skills/csharp-conventions.md`.

## Three first tickets

1. **A small feature** with clear rules.
2. **A bug** you can reproduce, labelled **bug**.
3. **A refactoring** of a class with few tests: pin it first ([11](11-refactoring-lab.md)).

Not yet: schema changes, security fixes, anything you could not review alone.

## Done when

- [ ] **Health & settings** shows your repository, all green.
- [ ] One real ticket of yours has an approved spec.
- [ ] You know the first thing you would change in `AGENTS.md` or `factory/`.

Back to the [guide](README.md).
