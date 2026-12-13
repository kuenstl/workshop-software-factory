# 5. Refine a ticket: a new idea or an existing feature

You take one ticket through **I Refine**, from an idea or an issue to an approved spec on GitHub. The
agent writes the rules and examples; you answer its questions, correct it and approve. Implementation
follows in [6. Implement](06-implement.md).

Choose one of the two, or let two pairs of your team take one each:

| | Option A: a new idea | Option B: an existing feature |
| --- | --- | --- |
| Ticket | "Boost", new to the thermostat | "Adjustable holding band", a change to code that exists |
| Starts as | Your own words in a chat; the factory creates the issue | A GitHub issue someone else wrote |
| The hard part | Saying everything that is not in the idea yet | Saying what changes **and** what stays as it is |

Have your card from [4. Write your own rules](04-write-your-own-rules.md) at hand: at the end you
compare it with the agent's draft.

## Option A: a new idea, Boost

People come home to a cold room, turn the target up to 28 °C "to make it warm faster" and forget to
turn it back down. A **Boost** button heats faster for a while and ends by itself. No issue exists yet:
the factory creates it when you approve the spec.

1. In the left navigation, open **I Refine** and click **New feature**.
2. There is no form. The chat starts at once, and your first message is the idea. Paste this text
   and send it:

   ```text
   When someone presses Boost, the room should warm up quickly. For the next 30 minutes the
   thermostat aims 2 °C above the set target, then it goes back to the set target by itself.
   Pressing Boost again during a boost starts the 30 minutes again. Setting a new target ends the
   boost. Why: people come home to a cold room and turn the target up to 28 °C, then forget to turn
   it back down.
   ```

3. Under **In the code today**, check what the agent found against
   `src/Acme.Thermostat/Thermostat.cs` in your clone. Does it know that `EffectiveTarget` exists and
   always returns the set target? That is where a boost goes.
4. Answers for the grilling rounds:

   | Likely question | Answer |
   | --- | --- |
   | Is there an upper limit for the boosted target? | `Never above 30 °C, the boost stops at 30 °C.` |
   | Does a boost survive a restart of the thermostat? | `No, after a restart there is no boost.` |
   | What if night mode or the schedule lowers the target during a boost? | `Boost wins for its 30 minutes.` |
   | Can a boost be cancelled? | `Setting a new target ends it; no extra cancel button.` |
   | Does the heating follow the boosted target? | `Yes, during a boost the thermostat heats to the boosted target.` |

   A good rule here: "While a boost is active, the effective target shall be the set target plus
   2 °C, at most 30 °C."

Then go on with [The refinement](#the-refinement).

## Option B: an existing feature, the holding band

Today the thermostat holds the room within a fixed band of 0.5 °C around the target
(`Thermostat.Hysteresis`), and `HeatingDemand.feature` pins exactly that behaviour. The change must
not quietly break it.

### Create the issues

This time the ticket starts as a GitHub issue. The factory reads it from your repository:

- The issue's title and text are the ticket.
- The list under a heading **Acceptance criteria** is read as the ticket's acceptance criteria.
- The label **bug** makes it a bug. The factory then picks the bug-fix run type for it.
- Every issue gets a key: the repository name in capitals, without hyphens, plus the issue number.
  For `thermostat-anna` issue 3 is `THERMOSTATANNA-3`.

1. Open a terminal in your clone (`cd thermostat-<your-name>`). `gh` creates the issues in the
   repository of the folder you are in. Run the commands; each one prints the new issue's address.
   The second and third are for [More tickets](#more-tickets) at the end.

   ```bash
   gh issue create --title 'Let installers set the holding band per room' --body '
   Today the thermostat holds the room within a fixed band of 0.5 °C around the target. In rooms
   with floor heating the heating switches on and off too often; in old buildings the band is too
   narrow to be comfortable. Installers want to set the band per thermostat, between 0.2 °C and
   2.0 °C. A thermostat without a setting keeps working exactly as today.

   ## Acceptance criteria

   - The band can be set per thermostat between 0.2 °C and 2.0 °C
   - Without a setting the band is 0.5 °C, as today'
   ```

   ```bash
   gh issue create --title 'Reject target temperatures outside the safe range' --body '
   Users must not be able to set a target that is unsafe for the heating system or the room.

   ## Acceptance criteria

   - A target below 5 °C or above 30 °C is rejected
   - A rejected target leaves the current target unchanged'
   ```

   ```bash
   gh issue create --title 'Night mode lowers the target temperature' --body '
   At night the thermostat should save energy by heating less.

   ## Acceptance criteria

   - Between 22:00 and 06:00 the effective target is 3 °C below the set target
   - Outside those hours the set target applies'
   ```

   No terminal at hand? Create them on GitHub with **Issues → New issue** instead, copying title and
   text (the part between the single quotes).
2. The factory picks up new issues by itself; there is no need to restart it. They appear under
   **Needs you** and **I Refine**.

### Start

1. Open **I Refine**, choose the holding-band issue and click **Start refinement**.
2. Under **In the code today**, check both lists against the code:
   - **Already there**: the fixed band of 0.5 °C, `Demand` with Heat, Hold and Off, and the spec
     `HeatingDemand.feature`.
   - **To change**: a way to set the band, and the check of its range.

   If the agent missed something, say so in your first answer.
3. Answers for the grilling rounds. Decide these questions; do not let the agent guess. Answer as the
   product owner would: what the installer and the residents notice, not classes or exceptions. How it is
   built is decided in the plan.

   | Question | One possible answer |
   | --- | --- |
   | What happens to a band outside 0.2–2.0 °C? | `The thermostat refuses it and keeps the band it had.` |
   | Is the band set only at installation, or later too? | `The installer sets it at installation and can change it later.` |
   | Is the band applied on both sides of the target? | `Yes, as today: the same distance above and below the target.` |

4. In **Rules**, make sure there is a rule for the default: "Without a setting, the band shall be
   0.5 °C." That rule keeps today's behaviour, and with it `HeatingDemand.feature`, valid.

## The refinement

The same for both options.

1. **Grilling.** The agent asks in rounds, shown as tabs. Answer in **Your answer**, one numbered line
   per question; `yes` accepts the agent's **Suggested answer**. A domain question is for the product
   owner, a technical one for a developer. Click **Send answers**. **Accept** closes a part,
   **Move on** skips the rest of a round, **Start over** begins again.
2. The chat goes through four parts: **idea → why → rules → examples**.
   - **Rules** are EARS sentences. Click **Accept rules** when every rule is testable and none is
     missing.
   - **Examples** are Given/When/Then scenarios per rule. Typical gap: only the happy path. Ask for the
     edge and the error case. Click **Accept examples**.
   - Disagree? Say in your own words what is wrong, or **Send back** to the rules with your reason.
3. **Compare with your card.** Lay your card from exercise 4 next to the draft. What did the agent find
   that you missed? What did you have that it did not? Write down one difference.

## Hide the right examples, pass the gate

Some examples are **Visible**: they go to the issue and to the agent that implements. Some are
**Hidden**: they stay in the factory and check the agent's work later. The agent cannot tailor its
code to a test it never sees.

1. In the draft, check the hidden example of each rule with two or more examples. By default it is the
   last one. A good hidden example is an edge case: 05:59 for night mode, exactly 30 °C for Boost or
   the safe range, 0.2 °C for the holding band.
2. Under **Today's code**, click **Check against today's code**. The factory runs the hidden
   scenarios against your repository's `main`. At least one must **fail**: the code does not do it
   yet. A scenario that already passes today checks nothing new. In option B the default rule passes
   already, because it is today's behaviour; that is expected.
3. Fix what the gate reports. Usually an example does not parse as Given/When/Then, or a grilling
   question is still open.
4. Check the **Definition of Ready** list. Every item must be met.
5. Approve:
   - Option A: **Approve and create in GitHub Issues**. Your repository gets a new issue.
   - Option B: **Approve and write to GitHub Issues**. The factory writes to the existing issue.

   Either way the issue gets one sub-issue per rule and a comment with the spec and the visible
   scenarios.

## Improve the refinement prompt: every guess becomes one line

You do not write prompts from scratch. You find where the agent guessed or got it wrong, and add one
line that prevents it. The prompts are in your [factory folder](03-your-factory-folder.md#where-it-is).

1. While you refine, note every place where the agent guessed, asked what you could have answered, or
   ignored a convention of your team.
2. Add **one** line per gap to `refinement/system.md`, with the reason. For example, the agent asked
   for the unit of the target again and again:
   `Temperatures are in °C, one decimal; do not ask for the unit.`
3. Check **Health & settings**: the factory folder must still be valid. Refine the same ticket again
   and compare the two drafts: how many EARS rules, hidden examples and vague words does each have?
4. Share your best line with the other teams.

The list of guesses is the real result: it shows which knowledge lives only in your team's heads and
belongs in a prompt or a document such as the repository's `AGENTS.md`.

## More tickets

Time left? Refine one of the issues you created in option B:

- **Reject target temperatures outside the safe range.** It changes `SetTarget`, which today accepts
  any value. The design question is what "rejected" means: an exception, a clamp to the nearest limit
  or a return value? The acceptance criteria say the target stays unchanged. Does your rule say what
  the caller gets?
- **Night mode lowers the target temperature.** Ask yourself: is 06:00 still night?

## Done when

- [ ] The issue on your repository has the approved spec, sub-issues per rule and the spec comment.
- [ ] Every rule with two or more examples has a hidden one, and at least one hidden scenario failed
      on today's code.
- [ ] Option B: there is a rule that keeps the 0.5 °C default.
- [ ] You wrote down one difference between your card and the agent's draft.
- [ ] One new line in `refinement/system.md`, with its reason.

Next: [6. Implement](06-implement.md)
