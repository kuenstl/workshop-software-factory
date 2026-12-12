# 6. Reports and retrospective

Not every run changes code. Report runs read the code or the factory's own runs and write a report.
They need no plan and change nothing.

## Create the issues

Each report run belongs to a standing ticket. In your clone, run:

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

Restart the factory so it reads the new issues: right-click its icon in the notification area,
choose **Quit**, then start **Software Factory** again.

## Tech-debt scan

1. Open **Metrics** (the chart icon) and find **Report runs**.
2. Choose the issue "Nightly tech-debt scan of the thermostat", and click **Scan tech debt**.
3. When the run has finished, its findings appear on **Metrics** under **Improve the factory**.
4. Compare it with what you saw in [2. The thermostat](02-the-thermostat.md):
   - Which findings would you turn into tickets?
   - Which are noise?
   - What did the scan miss?

## Factory retrospective

1. On **Metrics**, choose the issue "Weekly factory retrospective", and click **Run retrospective**.
2. The agent reads the factory's recent runs (yours from exercises 3 to 5) and proposes changes to
   the factory's prompts, skills and run types.
3. Discuss in your group: which one proposal would you adopt, and how would you know that it helped?

## Metrics

**Metrics** shows how your tickets moved through the stages:
- **Lead time** and **Station times**: how long each stage took;
- **Autonomy and quality**: how many runs finished without your help;
- **Cost**;
- **Gates and noise**: what the checks and the AI review caught.

Find the stage where your tickets waited the longest. That is
your bottleneck, and in most teams it is a human stage, not an agent's.

## Start over

To repeat an exercise from a clean state:

- **Thermostat:** reset your repository's `main` to the original. In your clone:

  ```bash
  git fetch https://github.com/kuenstl/thermostat-demo.git main
  ```

  ```bash
  git push --force origin FETCH_HEAD:main
  ```

  Close the issues and pull requests you no longer need on GitHub. Deleting your repository and creating a new one from
  the template works too, but then you connect the factory again (**Getting started → Run setup again**)
  and run the exercises'
  `gh issue create` commands again.
- **Factory:** after you deleted issues, restart the factory. It drops the tickets that your repository no
  longer lists; their runs stay in the history.

## Done when

- [ ] You turned one tech-debt finding into a new issue in your repository.
- [ ] Your group picked one retrospective proposal and said how to measure it.
