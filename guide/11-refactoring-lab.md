# 11. Refactoring lab: build the net, then refactor

Day 2, after Station 4. `HeatingSchedule` has no tests. Before an agent restructures it, you build a
safety net and check that the net holds.

| # | Step | Who | Today |
| --- | --- | --- | --- |
| 1 | **Pin**: tests that record what the code does today | agent (`add-tests`) | [Part A](#part-a-pin-and-sort-10-min) |
| 2 | **Sort**: keep, mark as bug, or delete each test | you | [Part A](#part-a-pin-and-sort-10-min) |
| 3 | **Prove**: mutation testing with Stryker.NET | you | [Part B](#part-b-try-stryker-and-fscheck-20-min) |
| 4 | **Refactor** behind read-only tests | agent (`refactor`) | [Afterwards](#afterwards-let-the-agent-refactor) |
| 5 | **Compare**: old and new give the same result | you, with FsCheck | [Part B](#part-b-try-stryker-and-fscheck-20-min) |

## Before you start

Open `src/Acme.Thermostat/HeatingSchedule.cs` in your clone after `git pull`.

- **Nested `if`s:** go on.
- **Already a table of periods** (you merged the refactoring in [7](07-bug-and-refactoring.md#refactoring-the-heating-schedule)):
  reset `main` as in [8. Start over](08-reports-and-retro.md#start-over), then create the refactoring issue
  again as in [7](07-bug-and-refactoring.md).

## Part A: Pin and sort (10 min)

### 1. Pin

Skip this step if the `add-tests` run already ran yesterday.

1. On **I Refine**, open **Refactor the heating schedule into a table of periods**.
2. Tick **Behaviour must not change (refactoring)**, click **Check against today's code**. All scenarios
   must pass. Approve the spec.
3. On **II Plan**, under **Another run type**, choose `add-tests`. Click **Approve and start**.
4. In the pull request, only files under `tests/` may change. Merge it when **build** is green.

Leave the issue open. You need it again afterwards.

### 2. Sort

1. Get the tests and make a branch:

   ```bash
   git switch main
   ```

   ```bash
   git pull
   ```

   ```bash
   git switch -c sort-heating-tests
   ```

2. Open `tests/Acme.Thermostat.Tests/HeatingScheduleTests.cs`. For each test, choose one:

   | The test shows … | You do |
   | --- | --- |
   | Behaviour you want | **Rename** it after the rule: `TargetFor_WhenWeekdayMorning_ShouldBeComfort` |
   | Behaviour that looks wrong | **Keep it**, add `_SuspectedBug` to the name, and note it on your bug list |
   | The same rule as another test | **Delete** it. One test per rule |

   Never change an expected value. Good places for bugs: hour 24, `HolidayMode`, Friday afternoon.

3. Run the tests, then push:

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

4. Merge when **build** is green. Then `git switch main` and `git pull`.

**Done when:** every test is renamed, marked or deleted, and you have a list of suspected bugs.

## Part B: Try Stryker and FsCheck (20 min)

No agent here. You try both tools yourself.

- **Stryker** breaks the code on purpose (`<` becomes `<=`) and runs your tests. A change that no test
  notices **survives**: a missing test.
- **FsCheck** tries 1,000 random inputs and checks one rule: the new code returns the same as the old code.

Make a branch for your work:

```bash
git switch -c prove-heating-tests
```

### 3. Stryker: is the net good?

1. Install it once, in the repository root:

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
   dotnet stryker --mutate "**/HeatingSchedule.cs" --reporter html
   ```

3. Open `StrykerOutput/<time>/reports/mutation-report.html`. **Write down the score.**
4. Pick one survivor in the report, for example `hour >= 8` becomes `hour > 8`. Write a test for exactly
   that case (here: 8 o'clock on a weekday).
5. Run Stryker again. **Write down the second score.**

### 5. FsCheck: new equals old

1. Copy the old class into the test project. Go back to the repository root first (`cd ../..`):

   ```bash
   git show main:src/Acme.Thermostat/HeatingSchedule.cs > tests/Acme.Thermostat.Tests/LegacyHeatingSchedule.cs
   ```

   In the copy, change the namespace to `Acme.Thermostat.Tests` and the class name to `LegacyHeatingSchedule`.
2. Add FsCheck: `<PackageVersion Include="FsCheck.Xunit" Version="3.3.2" />` in
   `Directory.Packages.props`, and `<PackageReference Include="FsCheck.Xunit" />` in the test project.
3. Add `tests/Acme.Thermostat.Tests/HeatingScheduleEquivalenceTests.cs`:

   ```csharp
   using FsCheck.Xunit;

   namespace Acme.Thermostat.Tests;

   public class HeatingScheduleEquivalenceTests
   {
     [Property(MaxTest = 1000)]
     public bool TargetFor_ShouldMatchLegacy(DayOfWeek day, byte h, bool holiday)
     {
       var cur = new HeatingSchedule { HolidayMode = holiday };
       var old = new LegacyHeatingSchedule { HolidayMode = holiday };
       return cur.TargetFor(day, h % 24, 20.0) == old.TargetFor(day, h % 24, 20.0);
     }
   }
   ```

4. Run `dotnet test`: green.
5. Now break one line in `HeatingSchedule.cs`, for example `<` to `<=`. Run `dotnet test` again. FsCheck
   shows the smallest input that fails. Undo your change.

Faster than the others? Add the same property for `Describe`.

**Done when:** two Stryker scores are written down, and FsCheck caught your broken line.

## Afterwards: let the agent refactor

Now the net is tested, so the agent can do step 4, also unattended:

1. Commit your new test and the FsCheck property, push, open a pull request, merge.
2. On **II Plan**, open the refactoring issue, choose `refactor` under **Another run type**, click **Start run**.
3. The factory runs your tests on the old code, then on the patch. It rejects a patch that changes a test.
4. After the merge, run `dotnet test`. FsCheck compares new and old. A counterexample becomes a new pinned
   test. Delete `LegacyHeatingSchedule` when you are done.

Next: [12. Prompt lab](12-prompt-lab.md)
