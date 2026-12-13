# 11. Refactoring lab: prove the net, then refactor

A refactoring must not change behaviour, and `HeatingSchedule` has no tests. This exercise builds a
safety net, tests the net, and only then lets the agent restructure the code. It takes the
refactoring of [exercise 6](06-bug-and-refactoring.md#refactoring-the-heating-schedule) one step
further: there the agent pins and restructures in one run; here you check the net in between.

The steps:

| # | Step | Who |
| --- | --- | --- |
| 1 | **Pin**: record what the code does today | agent (run type `add-tests`) |
| 2 | **Sort**: keep as specification, mark as suspected bug, or delete | you |
| 3 | **Prove**: mutation testing on the old code; tests for the survivors | tool, agent, you |
| 4 | **Refactor**: restructure behind read-only tests | agent (run type `refactor`) |
| 5 | **Compare**: old and new code agree on 1,000 random inputs | property test, you |

The factory runs steps 1 and 4. Mutation testing and the property test are tools **you** run: the
factory has no mutation tester yet, and the agent may not add packages (`Directory.Packages.props`
and `dotnet-tools.json` are protected paths).

## Create the issues

If you did not create the refactoring issue in exercise 6, create it now. Create the second one for
step 3:

```bash
gh issue create --title 'Refactor the heating schedule into a table of periods' --body '
HeatingSchedule grew into nested conditions that nobody dares to touch, and it has no tests.
Replace the conditions with a table of comfort and away periods per day. Behaviour must not change.

## Acceptance criteria

- Characterisation tests pin the current targets and period names before the code changes
- TargetFor and Describe return the same results as before for every day and hour'
```

## 1. Pin: the agent records today's behaviour

1. Refine the issue as in exercise 6: tick **Behaviour must not change (refactoring)**, and **Check
   against today's code** must pass for every scenario.
2. In **II Plan**, under **Another run type**, choose **Add missing tests for existing behaviour
   without changing production code.** The run type shows as `add-tests`. Do this before you approve.
3. **Approve and start**. The run may change files under `tests/` only; the patch guard enforces it.
4. When the pull request is open, review and merge it on GitHub. Wait for the **build** check.

## 2. Sort: what did the agent pin?

Open the new tests in your clone (`git pull`). Go through them and give each result one label:

- **Specification**: the behaviour is right. Rename the test so it says what the rule is.
- **Suspected bug**: the code does this today but should not. Keep the test, name it so, and write the
  bug on your list. Example: what does `Describe` return at 22:00 on a Wednesday, and
  what does `TargetFor` return there? Do they agree?
- **Delete**: no caller reaches the path.

## 3. Prove: are the tests strong enough?

A test that passes on the old code may not notice a change. Mutation testing changes the code in small
ways (a `<` becomes `<=`, a `+` becomes `-`) and runs your tests on each change. A **surviving**
mutant is a change that no test noticed: a hole in the net.

1. Install Stryker.NET as a tool of your repository, once:

   ```bash
   dotnet new tool-manifest
   ```

   ```bash
   dotnet tool install dotnet-stryker
   ```

2. Run it on the class, from the test project's folder:

   ```bash
   cd tests/Acme.Thermostat.Tests
   ```

   ```bash
   dotnet stryker --mutate "**/HeatingSchedule.cs" --reporter html --reporter json
   ```

   Open `StrykerOutput/<time>/reports/mutation-report.html`. Without tests, the score of
   `HeatingSchedule` is 0 %: every mutant has no coverage. Write down the score of your tests.
3. List the survivors with a line and the change. In PowerShell:

   ```powershell
   (Get-Content StrykerOutput\*\reports\mutation-report.json | ConvertFrom-Json).files.PSObject.Properties | ForEach-Object { $_.Value.mutants | Where-Object { $_.status -in 'Survived','NoCoverage' } | ForEach-Object { "line $($_.location.start.line): $($_.mutatorName) -> $($_.replacement)" } }
   ```
4. Take **three** survivors and give them to the agent as a ticket of type test:

   ```bash
   gh issue create --title 'Kill three surviving mutants in HeatingSchedule' --body '
   Mutation testing shows holes in the tests of HeatingSchedule. For each mutant below, write one test that
   fails on the mutant and passes on the current code. If a mutant changes nothing, say so; do not force a test.

   - line 31: `hour >= 8` becomes `hour > 8`   (example lines: use survivors from your report)
   - line 44: `baseTarget - 2.0` becomes `baseTarget + 2.0`
   - line 52: `hour < 22` becomes `hour <= 22`

   ## Acceptance criteria

   - Each listed mutant is killed by a new test, or the report says it changes nothing'
   ```

   Replace the three lines by survivors from your report. Refine it with **Behaviour must not
   change** ticked, choose the run type `add-tests` under **Another run type**, and run it. Review the
   tests: reject a test that pins a bug, and a mutant that changes nothing (an *equivalent* mutant).
5. Merge, run Stryker again, and write down the new score.

## 4. Refactor behind read-only tests

1. Open **II Plan** and the refactoring issue from step 1. Under **Another run type** choose
   `refactor`: **Restructure existing code without changing its behaviour; characterisation tests
   first.** Start the run (**Start run**, or **Approve and start** if the plan is not approved yet).
2. Verification runs your tests on the old code first (they must pass there)
   and then on the patch. The guard rejects a patch that edits, deletes or weakens them.
3. While it runs, do step 5.

## 5. Compare: new equals old on 1,000 inputs

The best property of a refactoring needs no knowledge of the rules: for every input the new code gives
what the old code gave. Keep the old class in the test project until the merge.

1. Copy the **old** class into the test project as a legacy class:

   ```bash
   git show main:src/Acme.Thermostat/HeatingSchedule.cs > tests/Acme.Thermostat.Tests/LegacyHeatingSchedule.cs
   ```

   In the copy, change the `namespace` to `Acme.Thermostat.Tests` and the class name to
   `LegacyHeatingSchedule`.
2. Add FsCheck. In `Directory.Packages.props` add
   `<PackageVersion Include="FsCheck.Xunit" Version="3.3.2" />`, and in the test project's `.csproj`
   `<PackageReference Include="FsCheck.Xunit" />`.
3. Write the property in `tests/Acme.Thermostat.Tests/HeatingScheduleEquivalenceTests.cs`:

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

   Add the same for `Describe`. Do the generators cover the real edge cases (hour 0, 23, Friday at 14)?
4. After the refactoring run is merged: `dotnet test` and `dotnet stryker` again.
   A counterexample from FsCheck becomes a new pinned test; start the run again.

## Done when

- [ ] The pinned tests are green on the old code and on the refactored code, and you did not edit them
      after the refactoring.
- [ ] The mutation score of the old code is written down (before and after step 3).
- [ ] The property "new = old" passes with 1,000 inputs.
- [ ] You have a list of suspected bugs that the pinning revealed.

Next: [12. Prompt lab](12-prompt-lab.md)
