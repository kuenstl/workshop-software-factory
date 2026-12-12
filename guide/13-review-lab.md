# 13. Review lab: find real problems, measure the noise

An AI review is only useful if people keep reading it. The number that decides is the **noise rate**:
how many comments you dismiss. In this exercise you review a pull request, plant three bugs, and tune
the reviewer until it finds bugs without crying wolf.

## How the factory reviews

On **IV Review** the factory lists the open pull requests from branches named `factory/…`. Every changed
block (hunk) is sorted by risk: a path in [`risk-zones.yaml`](08-your-factory-folder.md#what-is-in-it)
sets the lowest tier (here, anything with `Heating` in its name is **high**, other production code
**medium**, tests and docs **low**) and the reviewer may raise it, never lower it. **Run AI review**
reviews each hunk twice in two fresh sessions that never saw how the code was written, and keeps only
the findings both agree on. You accept or dismiss each one, and post the accepted ones to the pull
request. The factory enforces no number of approvers; that is your repository's branch protection.

## 1. Review a real pull request

1. Take a pull request of your earlier runs that is still open, or the one of
   [exercise 3](03-new-feature.md#stage-iv-review).
2. **Run AI review**. For every finding decide:
   - **useful**: it points at a real problem. **Accept**.
   - **neutral**: true but not worth a comment.
   - **noise**: wrong, or not worth reading. **Dismiss**.

   Count them. Neutral and noise are both dismissed; keep your own tally of the two.
3. **Metrics → Gates and noise** shows **AI review noise**: dismissed over decided findings.
   Your target: write one down before you start, for example "below 30 %".

## 2. Hide three bugs

The board accepts any open pull request from a `factory/` branch, so you can plant bugs yourself.

1. In your clone, make a branch:

   ```bash
   git switch -c factory/seeded-bugs
   ```
2. Write a small, correct-looking change in `HeatingSchedule.cs` and `Thermostat.cs` and plant **three**
   bugs, for example: `hour < 22` instead of `hour < 23` for the night; `>=` instead of `>` at the band
   edge in `Demand`; a changed sign in a target offset. Keep the tests green by not touching
   what they cover. Do not tell your neighbours which bugs.
3. Push the branch and open a pull request on GitHub:

   ```bash
   git push -u origin factory/seeded-bugs
   ```

   ```bash
   gh pr create --fill
   ```
4. **Race the AI.** Open **IV Review** and click **Run AI review** on the pull request. At the same
   time, let a person of **another team** (who does not know the three bugs) read the diff on GitHub
   for 10 minutes. Write down what each found.
5. Compare: who found more of the three, the AI or the person? Who raised more noise?

`HeatingSchedule.cs` is in the **high** tier and `Thermostat.cs` in **medium**, so the hunks of the schedule come first on the board.

## 3. Tune until the noise is low

1. Open `review/reviewer.md` and the skills in `review/skills/` in your
   [factory folder](08-your-factory-folder.md). Make **one** change per round. Typical:
   - say what is **not** worth a comment (style, naming) and why;
   - tell it to report only what it can justify from the hunk and its context;
   - require a severity and how sure it is, and keep the rule that low-confidence findings stay hidden.
2. Change `risk-zones.yaml` if a path is in the wrong tier, for example a new folder with logic.
3. Click **Run AI review again** on the pull request and compare: bugs found of three, findings dismissed,
   noise rate. Accepted, dismissed and posted findings of the earlier round stay.

Stop when the noise is below your target and the three bugs are found, or after three rounds.

## 4. Decide what blocks a merge

Write down your review rules:

- which findings block the merge (critical, major) and which are a note;
- which tier needs a second person (set it as a required review in your repository's branch
  protection or **CODEOWNERS** file; the factory does not do this);
- what the author does with a dismissed finding.

Close the seeded pull request without merging.

## Done when

- [ ] Tuned review prompts or zones, with the noise rate before and after.
- [ ] You can say how many of the three planted bugs the AI and the person found.
- [ ] Your review rules are written down.

Next: [14. End-to-end run](14-end-to-end.md)
