# 2. The thermostat

[Acme Thermostat](https://github.com/kuenstl/thermostat-demo) is a small C# library for a room
thermostat. It is the product you change in this workshop. Read it before you ask an agent to change
it: you can only judge a spec, a plan or a pull request if you know the code.

## The code

| File | What it does | Worth noticing |
| --- | --- | --- |
| `src/Acme.Thermostat/Thermostat.cs` | Holds the set target (default 20 °C). `Demand(room, time)` returns **Heat** below the band, **Hold** inside it and **Off** above it. | The band (hysteresis) is a fixed constant of 0.5 °C. `EffectiveTarget(time)` exists but always returns the set target: the place where time-dependent targets would go. `SetTarget` accepts any value. |
| `src/Acme.Thermostat/HeatingSchedule.cs` | The weekly schedule: `TargetFor(day, hour, baseTarget)` and `Describe(day, hour)` (Comfort, Away, Night, Holiday). | Nested conditions that grew over several releases, and no tests. |
| `src/Acme.Thermostat/UsageStatistics.cs` | Heating hours per day for the energy screen: averages of the last week and the last month. | Try it with no recorded day. |

## The tests

| Where | What |
| --- | --- |
| `tests/Acme.Thermostat.Tests/*Tests.cs` | xUnit unit tests, named `Method_WhenCondition_ShouldResult` |
| `tests/Acme.Thermostat.Tests/Features/*.feature` | Gherkin specs of today's behaviour (Reqnroll), one feature per behaviour |
| `tests/Acme.Thermostat.Tests/Steps/` | The step bindings that connect the Gherkin to the code |

Run them in your clone of the fork:

```bash
dotnet test
```

## The rules for agents

The repository's `AGENTS.md` tells every coding agent how to work here:

- tests define "done";
- new behaviour gets a scenario and unit tests;
- no test is deleted or weakened;
- a refactoring pins today's behaviour first.

The factory's agents read it as part of the repository. Read it once yourself, because in the review you
check whether the agent kept to it.

## Done when

- [ ] You can explain when the thermostat answers Heat, Hold and Off for a target of 20 °C.
- [ ] You found the class without tests and the method that misbehaves without data.

Next: [3. The backlog](03-backlog.md)
