# 5. Refine a ticket: a new idea or an existing feature

Take one ticket through **I Refine** to an approved spec. The agent writes the rules and examples; you
answer, correct and approve. Keep your card from [4](04-write-your-own-rules.md) at hand.

Choose one, or one per pair:

- **Option A, a new idea:** "Boost". You describe it in the chat; the factory creates the issue.
- **Option B, an existing feature:** "Adjustable holding band". It starts as a GitHub issue. Harder:
  the spec must also say what stays as it is.

## Option A: a new idea, Boost

1. Open **I Refine** and click **New feature**. Send this as your first message:

   ```text
   When someone presses Boost, the room should warm up quickly. For the next 30 minutes the
   thermostat aims 2 °C above the set target, then it goes back to the set target by itself.
   Pressing Boost again during a boost starts the 30 minutes again. Setting a new target ends the
   boost. Why: people come home to a cold room and turn the target up to 28 °C, then forget to turn
   it back down.
   ```

2. Under **In the code today**: does the agent know that `EffectiveTarget` in `Thermostat.cs` exists
   and always returns the set target? That is where a boost goes.
3. Answers for the questions:

   | Likely question | Answer |
   | --- | --- |
   | Is there an upper limit? | `Never above 30 °C, the boost stops at 30 °C.` |
   | Does a boost survive a restart? | `No, after a restart there is no boost.` |
   | What if night mode or the schedule lowers the target? | `Boost wins for its 30 minutes.` |
   | Can a boost be cancelled? | `Setting a new target ends it; no extra cancel button.` |
   | Does the heating follow the boosted target? | `Yes, during a boost the thermostat heats to the boosted target.` |

Go on with [The refinement](#the-refinement).

## Option B: an existing feature, the holding band

Today the thermostat holds the room within a fixed 0.5 °C around the target, and
`HeatingDemand.feature` pins that.

1. In your clone, create the issue:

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

   It appears under **I Refine** after a moment. No terminal? Use **Issues → New issue** on GitHub.
2. Open **I Refine**, choose the issue and click **Start refinement**.
3. Under **In the code today**, check: **Already there** names the fixed 0.5 °C band and
   `HeatingDemand.feature`; **To change** names setting the band and checking its range. Missing
   something? Say so in your first answer.
4. Answers for the questions. Answer as the product owner: what people notice, not classes or exceptions.

   | Question | Answer |
   | --- | --- |
   | What happens to a band outside 0.2–2.0 °C? | `The thermostat refuses it and keeps the band it had.` |
   | Is the band set only at installation, or later too? | `The installer sets it at installation and can change it later.` |
   | Is the band applied on both sides of the target? | `Yes, as today: the same distance above and below the target.` |

5. Make sure one rule keeps today's behaviour: "Without a setting, the band shall be 0.5 °C."

## The refinement

1. **Questions.** The agent asks in rounds. Answer in **Your answer**, one numbered line per question;
   `yes` accepts its **Suggested answer**. Click **Send answers**.
2. **Rules and examples.** Accept the rules when each is testable and none is missing. Accept the
   examples when every rule has an edge and an error case, not only the happy path. Disagree? Say what
   is wrong in your own words.
3. **Compare with your card.** What did the agent find that you missed, and the other way round?

## Hide the right examples, pass the gate

**Hidden** examples stay in the factory and check the agent's work later; the agent never sees them.

1. Check the hidden example of each rule (default: the last one). Prefer an edge case: exactly 30 °C
   for Boost, exactly 0.2 °C for the band.
2. Click **Check against today's code**. At least one hidden scenario must **fail**: the code does not do
   it yet. (Option B's default rule passes today; that is expected.)
3. Fix what the gate reports, then check that every **Definition of Ready** item is met.
4. Approve: **Approve and create in GitHub Issues** (A) or **Approve and write to GitHub Issues** (B).
   The issue gets the spec, the visible scenarios and one sub-issue per rule.

## Improve the refinement prompt: every guess becomes one line

1. Note every place where the agent guessed, asked what you could have answered, or ignored a team
   convention.
2. Add one line per guess to `refinement/system.md` in your [factory folder](03-your-factory-folder.md),
   with the reason. Example: `Temperatures are in °C, one decimal; do not ask for the unit.`
3. Refine the same ticket again and compare the drafts: rules, hidden examples, vague words.
4. Share your best line with the other teams.

## Done when

- [ ] The issue has the approved spec and one sub-issue per rule.
- [ ] A hidden scenario failed on today's code.
- [ ] Option B: a rule keeps the 0.5 °C default.
- [ ] One difference between your card and the agent's draft, written down.
- [ ] One new line in `refinement/system.md`.

Next: [6. Implement](06-implement.md)
