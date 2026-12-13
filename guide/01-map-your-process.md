# 1. Map your development process

The first exercise of the workshop, as a group: you draw how work flows through your team today, from
an idea to a merged change, so that everyone shares one picture of your software process. You need no
factory for this page; the thermostat is not involved.

## Before you start

Teams of 2 to 3. Per team: a wall or a big sheet, sticky notes, and about 5 real work items of the
last months with their timestamps.

Where the timestamps come from:

- **Jira:** the item's history (created, each status change, done).
- **GitHub:** per issue, created and closed time, and per pull request, opened and merged time:

  ```bash
  gh issue list --state closed --limit 5 --json number,title,createdAt,closedAt
  ```

  ```bash
  gh pr list --state merged --limit 5 --json number,title,createdAt,mergedAt
  ```

## The map

1. Write the steps of one item from idea to merged change, one note per step: **who**, **which
   tool**.
2. Under each step write **work time** and **wait time** until the next step. Use the real
   timestamps, not estimates.
3. Draw an arrow back wherever work returned for rework, and write how often that happens.
4. Check the map against your other items and add the steps they took that the first one did not.
5. Present in 3 minutes. Circle the bottleneck: the step with the longest wait in front of it.

Flow efficiency of your map: active time divided by total time. In the typical example 10 hours of work
take 9 days, which is about 5 %.

## Done when

- [ ] One shared map of your process, with work and wait times, rework arrows and the bottleneck
      marked.
- [ ] You took a photo of it. It is the baseline for [14. End-to-end](14-end-to-end.md).

Next: [2. Setup](02-setup.md)
