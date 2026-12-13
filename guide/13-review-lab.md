# 13. Review lab: find real problems, measure the noise

An AI review helps only if people keep reading it. The number that decides is the **noise rate**: the
share of findings you dismiss. Write down your target first, for example "below 30 %".

## 1. Review a real pull request

1. On **IV Review**, take an open pull request of your runs, or the one of
   [6](06-implement.md#stage-iv-review).
2. **Run AI review**. Mark each finding **useful** (accept), **neutral** or **noise** (dismiss). Count them.
3. **Metrics → Gates and noise** shows the noise rate.

## 2. Hide three bugs

1. In your clone:

   ```bash
   git switch -c factory/seeded-bugs
   ```

2. Make a small, correct-looking change in `HeatingSchedule.cs` and `Thermostat.cs` with **three**
   bugs, for example `hour < 22` instead of `hour < 23`, `>=` instead of `>`, a flipped sign. Keep the
   tests green. Tell no one.
3. Push and open a pull request:

   ```bash
   git push -u origin factory/seeded-bugs
   ```

   ```bash
   gh pr create --fill
   ```

4. **Race:** click **Run AI review**, while someone from another team reads the diff on GitHub for 10
   minutes. Who found more of the three? Who raised more noise?

## 3. Tune until the noise is low

1. Change **one** thing per round in `review/reviewer.md` or `review/skills/`, for example: say what is
   not worth a comment, or allow only findings it can justify from the code.
2. A path in the wrong tier? Fix `risk-zones.yaml`.
3. Click **Run AI review again** and compare.

Stop when the noise is below target and the bugs are found, or after three rounds.

## 4. Decide what blocks a merge

Write down which findings block a merge, which tier needs a second person (set in your repository's
branch protection or CODEOWNERS), and what to do with a dismissed finding. Close the seeded pull
request without merging.

## Done when

- [ ] The noise rate before and after tuning.
- [ ] How many of the three bugs the AI and the person found.
- [ ] Your review rules, written down.

Next: [14. End-to-end run](14-end-to-end.md)
