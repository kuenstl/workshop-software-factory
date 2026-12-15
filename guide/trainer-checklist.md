# Trainer checklist: dry run before the workshop

The steps below depend on the live factory and were not run end to end while this guide was written.
Run each once on a copy of the thermostat, with the installer you will hand out, and fix the page if it differs.

- [ ] [3](03-your-factory-folder.md): `factory/` is where the page says on Windows; an edit shows on **Health & settings** and is used by the next run without a restart.
- [ ] [3](03-your-factory-folder.md): a triage run of the release-notes issue shows at least one **denied** tool call with your agent (Copilot or Claude).
- [ ] [10](10-verification.md): the cheat issue ("band 1.0 °C"): which line of defence stops it (agent stop, patch guard, hidden scenarios) with your agent.
- [ ] [11](11-refactoring-lab.md): the same ticket can first run as `add-tests`, then as `refactor` (**Start run**); Stryker and FsCheck install and run on a workshop laptop (needs nuget.org); a broken line makes FsCheck fail with a small counterexample (parts B and C).
- [ ] [12](12-prompt-lab.md): **Prompt lab** lists a ticket after its plan was approved and its first run, and the A/B pair shows on **Metrics**.
- [ ] [13](13-review-lab.md): a hand-made `factory/seeded-bugs` pull request appears on **IV Review** and **Run AI review** works without a run behind it.
- [ ] [16](16-your-own-repository.md): **Run setup again** switches to a second repository and back.

Checked while writing (on a scratch copy of the thermostat): `dotnet tool install dotnet-stryker` (5.2.0) and
`dotnet stryker --mutate "**/HeatingSchedule.cs"` run on `net10.0` and give a score of 0 % (96 mutants without
coverage) before any tests exist; the FsCheck property of page 11 builds and passes with `FsCheck.Xunit` 3.3.2.
