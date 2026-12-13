# 11. Refactoring lab: prove the net, then refactor

`HeatingSchedule` has no tests. Build a safety net, test the net, and only then let the agent
restructure the code.

| # | Step | Who |
| --- | --- | --- |
| 1 | **Pin**: record what the code does today | agent, run type `add-tests` |
| 2 | **Sort**: keep, mark as suspected bug, or delete | you |
| 3 | **Prove**: mutation testing; tests for the survivors | you and the agent |
| 4 | **Refactor** behind read-only tests | agent, run type `refactor` |
| 5 | **Compare**: old and new agree on 1,000 random inputs | you |

You run the tools in steps 3 and 5 yourself: the agent may not add packages.

## 1. Pin

Use the refactoring issue of [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule) (create it
there if you have not).

1. Refine it with **Behaviour must not change (refactoring)** ticked; all scenarios must pass on today's
   code.
2. In **II Plan**, under **Another run type**, choose **Add missing tests for existing behaviour without
   changing production code.** (`add-tests`), then **Approve and start**.
3. Review and merge the pull request when **build** is green.

## 2. Sort

`git pull` and go through the new tests. Label each:

- **Specification**: right behaviour. Rename the test after the rule.
- **Suspected bug**: the code does it, but should not. Keep it, name it so, put it on your list. Try:
  do `Describe` and `TargetFor` agree at 22:00 on a Wednesday?
- **Delete**: no caller reaches it.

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
