# 11. Refactoring lab: test the tests, then refactor

`HeatingSchedule` in the thermostat repository has no tests. Before an agent may change it, we need tests,
and we need to know that those tests catch mistakes.

| Part | What you do | Who | Time |
| --- | --- | --- | --- |
| [A](#a-pin-and-sort) | Pin today's behaviour, then sort the tests | agent, then you | 10 min |
| [B](#b-stryker-do-the-tests-notice-a-broken-line) | Stryker: do the tests notice a broken line? | you | 10 min |
| [C](#c-fscheck-new-equals-old) | FsCheck: new code returns the same as old code | you | 10 min |
| [D](#d-optional-let-the-agent-refactor) | Optional: let the agent refactor | agent | later |

Parts B and C run without the agent: you try the two tools yourself.

## Before you start

```bash
git switch main
```

```bash
git pull
```

Open `src/Acme.Thermostat/HeatingSchedule.cs`. If it already is a table of periods (you merged the refactoring
in [7](07-bug-and-refactoring.md)), reset `main` as in [8. Start over](08-reports-and-retro.md#start-over).

## A. Pin and sort

**Pin: the agent records what the code does today.**

1. **I Refine**: open the issue **Refactor the heating schedule into a table of periods**.
2. Tick **Behaviour must not change (refactoring)**, click **Check against today's code**, approve the spec.
3. **II Plan**: under **Another run type** choose `add-tests`, click **Approve and start**.
4. When the pull request is open: only files under `tests/` may change. Merge it when **build** is green.

**Sort: you decide what each test means.**

```bash
git pull
```

```bash
git switch -c sort-heating-tests
```

Open `tests/Acme.Thermostat.Tests/HeatingScheduleTests.cs`. For each test:

| The test shows … | You do |
| --- | --- |
| Behaviour you want | Keep it. Rename it after the rule, e.g. `TargetFor_WhenWeekdayMorning_ShouldBeComfort` |
| Behaviour that looks wrong | Keep it. Add `_SuspectedBug` to the name and write it on your bug list |
| The same rule as another test | Delete it |

Never change an expected value. Then:

```bash
dotnet test
```

```bash
git commit -am "Sort the heating schedule tests"
```

```bash
git push -u origin sort-heating-tests
```

Open a pull request, merge it, then `git switch main` and `git pull`.

## B. Stryker: do the tests notice a broken line?

Stryker changes your code in small ways (`<` becomes `<=`) and runs the tests each time.
A test fails: the change was caught (**killed**). All tests stay green: no test checks that line (**survived**).

1. Install Stryker once, in the repository root:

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
   dotnet stryker --mutate "**/HeatingSchedule.cs"
   ```

3. Open `StrykerOutput/<time>/reports/mutation-report.html`. Write down the **mutation score**.
4. Click a red **Survived** mutant, for example `hour >= 8` became `hour > 8`.
5. Write one test that fails on that change: here, Monday at exactly 8 o'clock.
6. Run Stryker again. The mutant is now killed and the score went up. Write down the new score.

## C. FsCheck: new equals old

FsCheck generates random inputs and checks a rule for all of them. Our rule: the new code returns the same as
the old code. If not, FsCheck shows the smallest input where they differ.

1. Copy today's class into the test project as the "old" version:

   ```bash
   git show main:src/Acme.Thermostat/HeatingSchedule.cs > LegacyHeatingSchedule.cs
   ```

   In the copy, rename the class to `LegacyHeatingSchedule` and the namespace to `Acme.Thermostat.Tests`.

2. Add FsCheck: in `Directory.Packages.props` add `<PackageVersion Include="FsCheck.Xunit" Version="3.3.2" />`,
   in the test project add `<PackageReference Include="FsCheck.Xunit" />`.

3. Add `HeatingScheduleEquivalenceTests.cs` to the test project:

   ```csharp
   using FsCheck.Xunit;

   namespace Acme.Thermostat.Tests;

   public class HeatingScheduleEquivalenceTests
   {
     [Property(MaxTest = 1000)]
     public bool TargetFor_ShouldMatchLegacy(DayOfWeek day, byte hourByte, bool holiday)
     {
       var hour = hourByte % 24;
       var current = new HeatingSchedule { HolidayMode = holiday };
       var legacy = new LegacyHeatingSchedule { HolidayMode = holiday };
       return current.TargetFor(day, hour, 20.0) == legacy.TargetFor(day, hour, 20.0);
     }
   }
   ```

4. Run `dotnet test`. It is green: today, new and old are the same code.
5. Now break one line in `src/Acme.Thermostat/HeatingSchedule.cs`, for example `<` to `<=`.
6. Run `dotnet test` again. FsCheck fails and prints the smallest input where new and old differ.
7. Undo your change (`git checkout src/`).

Faster? Add the same property for `Describe`.

## D. Optional: let the agent refactor

With tests that bite (B) and a "new equals old" check (C), the agent may now restructure the code.

1. **II Plan**: open the refactoring issue, choose run type `refactor`, click **Start run**.
2. The factory runs your tests on the old code and on the patch, and rejects a patch that changes a test.
3. After the merge, run `dotnet test`: the FsCheck property must stay green. A counterexample becomes a new test.

## Done when

- [ ] Every pinned test is renamed, marked as suspected bug, or deleted.
- [ ] Two mutation scores are written down: before and after your test.
- [ ] FsCheck caught your broken line.

Next: [13. Review lab](13-review-lab.md)
