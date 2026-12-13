# 11. Refactoring lab: prove the net, then refactor

`HeatingSchedule` has no tests. Build a safety net, test the net, and only then let the agent
restructure the code.

| # | Step | Who |
| --- | --- | --- |
| 1 | **Pin**: tests that record what the code does today | agent, run type `add-tests` |
| 2 | **Sort**: rename, mark as suspected bug, or delete each test | you, in your clone |
| 3 | **Prove**: mutation testing; tests for the survivors | you and the agent |
| 4 | **Refactor** behind read-only tests | agent, run type `refactor` |
| 5 | **Compare**: old and new agree on 1,000 random inputs | you |

You run the tools in steps 3 and 5 yourself: the agent may not add packages.

## Before you start

Open `src/Acme.Thermostat/HeatingSchedule.cs` in your clone (after `git pull` on `main`).

- **Nested `if`s, no tests for it:** go on.
- **Already a table of periods** (you merged the refactoring in [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule)):
  reset `main` as in [8. Start over](08-reports-and-retro.md#start-over), then create the refactoring issue
  again with the `gh issue create` command from [7](07-bug-and-refactoring.md).

## 1. Pin: the agent writes tests for today's code

The agent writes tests that record what `HeatingSchedule` returns today, right or wrong. It does not touch
the class itself.

1. On **I Refine**, open the issue **Refactor the heating schedule into a table of periods**.
2. Tick **Behaviour must not change (refactoring)** and click **Check against today's code**. Every
   scenario must **pass**: they describe today's behaviour. A red one is wrong: correct it with the agent.
3. Approve the spec.
4. On **II Plan**, open the plan. Under **Another run type**, choose **Add missing tests for existing
   behaviour without changing production code.** (shows as `add-tests`). Click **Approve and start**.
5. When the run has opened its pull request, check **Files changed** on GitHub: only files under `tests/`.
6. Merge it on GitHub when **build** is green.

The issue stays open: you use it again in step 4.

## 2. Sort: you decide what each test means

The agent pinned everything, including bugs and noise. Now you decide, test by test.

1. Get the new tests:

   ```bash
   git switch main
   ```

   ```bash
   git pull
   ```

2. Make a branch for your changes:

   ```bash
   git switch -c sort-heating-tests
   ```

3. Open the test files the pull request added, for example `tests/Acme.Thermostat.Tests/HeatingScheduleTests.cs`.
   For each test, do one of three things:

   | The test shows … | You do | Example |
   | --- | --- | --- |
   | Behaviour you want | **Keep.** Rename the method after the rule, as `Method_WhenCondition_ShouldResult` | `TargetFor_Monday7_Returns20` becomes `TargetFor_WhenWeekdayMorning_ShouldBeComfort` |
   | Behaviour that looks wrong | **Keep it unchanged**, add `_SuspectedBug` to the name and a comment why. Write it on your bug list | `Describe_WhenHourIs24_ShouldBeNight_SuspectedBug`: `TargetFor` throws for hour 24, `Describe` does not |
   | The same rule as another test | **Delete.** One test per rule; each boundary (7→8, 21→22) is its own rule | Five tests for 9, 10, 11, 12 and 13 o'clock on a Tuesday |

   Never change an expected value. These tests record what the code does today, not what it should do.
   Places to look for suspected bugs: hours outside 0 to 23, `HolidayMode` (it ignores `baseTarget`),
   Friday afternoon.

4. Check that all tests still pass, then push and open a pull request:

   ```bash
   dotnet test
   ```

   ```bash
   git commit -am "Sort the heating schedule tests"
   ```

   ```bash
   git push -u origin sort-heating-tests
   ```

   ```bash
   gh pr create --fill
   ```

5. Merge it on GitHub when **build** is green, then update your clone:

   ```bash
   git switch main
   ```

   ```bash
   git pull
   ```

## 3. Prove

Mutation testing makes small changes to the code (`<` becomes `<=`) and runs your tests. A **surviving**
mutant is a change no test noticed.

1. Install Stryker.NET once, in the repository root:

   ```bash
   dotnet new tool-manifest
   ```

   ```bash
   dotnet tool install dotnet-stryker
   ```

2. Run it from the test project:

   ```bash
   cd tests/Acme.Thermostat.Tests
   ```

   ```bash
   dotnet stryker --mutate "**/HeatingSchedule.cs" --reporter html --reporter json
   ```

   Open `StrykerOutput/<time>/reports/mutation-report.html` and write down the score.
3. List the survivors (PowerShell):

   ```powershell
   (Get-Content StrykerOutput\*\reports\mutation-report.json | ConvertFrom-Json).files.PSObject.Properties | ForEach-Object { $_.Value.mutants | Where-Object { $_.status -in 'Survived','NoCoverage' } | ForEach-Object { "line $($_.location.start.line): $($_.mutatorName) -> $($_.replacement)" } }
   ```

4. Give three survivors to the agent. Replace the three example lines with yours:

   ```bash
   gh issue create --title 'Kill three surviving mutants in HeatingSchedule' --body '
   Mutation testing shows holes in the tests of HeatingSchedule. For each mutant below, write one test that
   fails on the mutant and passes on the current code. If a mutant changes nothing, say so; do not force a test.

   - line 31: `hour >= 8` becomes `hour > 8`
   - line 44: `baseTarget - 2.0` becomes `baseTarget + 2.0`
   - line 52: `hour < 22` becomes `hour <= 22`

   ## Acceptance criteria

   - Each listed mutant is killed by a new test, or the report says it changes nothing'
   ```

   Refine with **Behaviour must not change** ticked, run as `add-tests`. Reject a test that pins a bug.
5. Merge, run Stryker again, write down the new score.

## 4. Refactor

1. In **II Plan**, open the refactoring issue, choose the run type `refactor` under **Another run type**
   and click **Start run**.
2. The factory runs your tests on the old code, then on the patch, and rejects a patch that changes them.
3. Meanwhile, do step 5.

## 5. Compare: new equals old

1. Copy the old class into the test project:

   ```bash
   git show main:src/Acme.Thermostat/HeatingSchedule.cs > tests/Acme.Thermostat.Tests/LegacyHeatingSchedule.cs
   ```

   In the copy, set the namespace to `Acme.Thermostat.Tests` and the class name to `LegacyHeatingSchedule`.
2. Add FsCheck: `<PackageVersion Include="FsCheck.Xunit" Version="3.3.2" />` in
   `Directory.Packages.props`, `<PackageReference Include="FsCheck.Xunit" />` in the test project.
3. Add `tests/Acme.Thermostat.Tests/HeatingScheduleEquivalenceTests.cs`:

   ```csharp
   using FsCheck.Xunit;

   namespace Acme.Thermostat.Tests;

   public class HeatingScheduleEquivalenceTests
   {
     [Property(MaxTest = 1000)]
     public bool TargetFor_WhenAnyInput_ShouldMatchLegacy(DayOfWeek day, byte hourByte, bool holiday)
     {
       var hour = hourByte % 24;
       var current = new HeatingSchedule { HolidayMode = holiday };
       var legacy = new LegacyHeatingSchedule { HolidayMode = holiday };
       return current.TargetFor(day, hour, 20.0) == legacy.TargetFor(day, hour, 20.0);
     }
   }
   ```

   Add the same for `Describe`.
4. After the refactoring is merged, run `dotnet test`. A counterexample becomes a new pinned test.

## Done when

- [ ] The pinned tests pass on the old and the new code, unedited.
- [ ] Mutation scores before and after step 3 are written down.
- [ ] "New equals old" passes 1,000 inputs.
- [ ] You have a list of suspected bugs.

Next: [12. Prompt lab](12-prompt-lab.md)
