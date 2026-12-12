# 7. Map your development process

Group work before the factory runs anything: you draw how work flows through your team today, so you
can see where the factory helps and where waiting is the real problem. You need no factory for this
page; the thermostat is not involved.

## Before you start

Teams of 2 to 3. Per team: a wall or a big sheet, sticky notes in three colours, and 5 to 10 real
work items of the last months with their timestamps.

Where the timestamps come from:

- **Jira:** the item's history (created, each status change, done).
- **GitHub:** per issue, created and closed time, and per pull request, opened and merged time:

  ```bash
  gh issue list --state closed --limit 10 --json number,title,createdAt,closedAt
  ```

  ```bash
  gh pr list --state merged --limit 10 --json number,title,createdAt,mergedAt
  ```

## The map

1. Write the steps of one item from idea to merged change, one note per step: **who**, **which
   tool**.
2. Under each step write **work time** and **wait time** until the next step. Use the real
   timestamps, not estimates.
3. Draw an arrow back wherever work returned for rework, and write how often that happens.
4. Colour each step for AI:
   - green: a factory step can do it (a clear result, such as a spec or a pull request, and a check a
     machine can run, such as tests);
   - yellow: the agent helps and a person decides;
   - red: a person decides alone (approvals, releases).
5. Present in 3 minutes. Circle the bottleneck: the step with the longest wait in front of it.
6. Put what all teams share onto the factory's stations: **I Refine, II Plan, III Implementation, IV
   Review**. Differences between teams become settings (`factory/`), not separate factories; see
   [8. Your factory folder](08-your-factory-folder.md).

Flow efficiency of your map: active time divided by total time. In the typical example 10 hours of work
take 9 days, which is about 5 %.

## Done when

- [ ] One shared station map with waiting points, red steps and the bottleneck marked.
- [ ] You took a photo of it. It is the baseline for [14. End-to-end](14-end-to-end.md).

Next: [1. Setup](01-setup.md)
