# 1. Map your development process

As a group, draw how work flows through your team today, from idea to merged change. No factory needed.

**You need:** teams of 2 to 3, a wall or a big sheet, sticky notes, and about 5 real work items of the
last months with their timestamps (Jira: the item's history; GitHub: see below).

```bash
gh issue list --state closed --limit 5 --json number,title,createdAt,closedAt
```

```bash
gh pr list --state merged --limit 5 --json number,title,createdAt,mergedAt
```

## The map

1. Write the steps of one item, one note per step: **who** and **which tool**.
2. Under each step write **work time** and **wait time** until the next step, from the timestamps.
3. Draw an arrow back wherever work went back for rework, and how often.
4. Add the steps your other items took.
5. Present in 3 minutes. Circle the bottleneck: the step with the longest wait in front of it.

Flow efficiency = work time ÷ total time. Typical: 10 hours of work in 9 days, about 5 %.

## Example of a finished map

Five tickets of one team, from idea to release (made-up numbers, typical shape):

| Step | Who · tool | Work | Wait before next step |
| --- | --- | --- | --- |
| Ticket | PO · Jira | 1 h | 3 days |
| Refine | Team · Jira | 2 h | 2 days |
| Code | Dev · IDE | 6 h | **4 days** |
| Review | Dev · Bitbucket | 1 h | 2 days |
| Test | QA · test env | 3 h | 3 days |
| Release | Ops · pipeline | 1 h | |

- Rework arrows: Review → Code, 2 of 5 tickets. Test → Refine, 1 of 5 (unclear acceptance criteria).
- Lead time about 15 days, 14 hours of work: flow efficiency 14 h ÷ (15 × 24 h) ≈ 4 %.
- Bottleneck: the 4-day wait for review, the longest wait in the stream. Circle it.

## Done when

- [ ] One shared map with work and wait times, rework arrows and the bottleneck.
- [ ] A photo of it: the baseline for [14. End-to-end](14-end-to-end.md).

Next: [2. Setup](02-setup.md)
