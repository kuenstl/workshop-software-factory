# 8. Reports and retrospective

Report runs read the code or the factory's own runs and write a report. They change nothing.

## Create the issues

```bash
gh issue create --title 'Nightly tech-debt scan of the thermostat' --body '
A standing ticket for the tech-debt scan: the agent reads the code and reports what slows the team down.
Nothing is changed; the team turns findings into tickets.'
```

```bash
gh issue create --title 'Weekly factory retrospective' --body '
A standing ticket for the factory retrospective: the agent reads the recent runs of the factory and
proposes changes to its prompts, skills and run types. Nothing is changed; the team decides what to adopt.'
```

## Tech-debt scan

1. Open **Metrics → Report runs**, choose "Nightly tech-debt scan" and click **Scan tech debt**.
2. The findings appear under **Improve the factory**. Which would you turn into tickets? Which are
   noise? What did it miss?

## Factory retrospective

1. On **Metrics**, choose "Weekly factory retrospective" and click **Run retrospective**.
2. It proposes changes to prompts, skills and run types from your recent runs. Which one would you
   adopt, and how would you know it helped?

## Metrics

**Metrics** shows **Lead time**, **Station times**, **Autonomy and quality**, **Cost** and **Gates and
noise**. Find the stage where your tickets waited longest: your bottleneck. Usually it is a human one.

## Start over

To reset your thermostat's `main` to the original, in your clone:

```bash
git fetch https://github.com/kuenstl/thermostat-demo.git main
```

```bash
git push --force origin FETCH_HEAD:main
```

Close the issues and pull requests you no longer need. The factory needs nothing.

## Done when

- [ ] One tech-debt finding is a new issue.
- [ ] Your group picked one retrospective proposal and said how to measure it.

Next: [9. Run review](09-run-review.md)
