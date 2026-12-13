# 4. Write your own rules: EARS and Gherkin by hand

Before the agent writes rules and examples for you, write one set yourself. Then you know what a good
rule looks like, and in [5. Refine](05-refine.md) you can judge the agent's draft instead of just
accepting it.

Pairs, paper or an index card, no laptop. 10 minutes, stop hard.

## What you write

On one card:

1. **Two rules** as EARS sentences.
2. For **one** of them, **three examples** in Given/When/Then: a normal case, an edge case and an
   error case.

Take your team's own feature idea. No idea at hand? Take ACME-102: *Reject target temperatures
outside the safe range of 5 °C to 30 °C.*

## EARS: one keyword, one kind of rule

A rule is one sentence that is always true. The keyword at the start tells you its type:

| Pattern | Template | Thermostat example |
| --- | --- | --- |
| Always | The `<system>` shall `<response>`. | The thermostat shall save every target change. |
| Event (**When**) | When `<trigger>`, the `<system>` shall `<response>`. | When the status screen opens, the thermostat shall show the firmware version. |
| State (**While**) | While `<state>`, the `<system>` shall `<response>`. | While it is night (22:00–05:59), the thermostat shall lower the target by 3 °C. |
| Error (**If … then**) | If `<unwanted condition>`, then the `<system>` shall `<response>`. | If a target is below 5 °C or above 30 °C, then the thermostat shall reject it. |
| Option (**Where**) | Where `<feature is on>`, the `<system>` shall `<response>`. | Where holiday mode is on, the schedule shall use 12 °C. |

A good rule:

- has **one** `shall`, so it is one rule, not two;
- names numbers and units (`3 °C`, `22:00`), not "a bit" or "at night";
- says what happens, not how the code does it.

## Gherkin: one example, written as a test

An example is a concrete case with real values. Written as a scenario, it becomes a test:

```gherkin
Scenario: A target above the safe range is rejected
  Given a target of 20 °C
  When the user sets 31 °C
  Then the change is rejected
  And the target stays 20 °C
```

- **Given**: the state before. **When**: the one action. **Then**: what you can observe afterwards.
- One behaviour per scenario, real values, no class or method names.
- Careful: the **When** of EARS is the trigger of the rule; the **When** of Gherkin is the action of
  one example.

## Your card

Copy this onto your card and fill in the gaps:

```text
Feature: ______________________________________________

Rule 1 (EARS): ________________________________________
               ________________________________ shall ____________________

Rule 2 (EARS): ________________________________________
               ________________________________ shall ____________________

Examples for rule __:

  Normal case
    Given ______________________________________________
    When  ______________________________________________
    Then  ______________________________________________

  Edge case (on the limit)
    Given ______________________________________________
    When  ______________________________________________
    Then  ______________________________________________

  Error case
    Given ______________________________________________
    When  ______________________________________________
    Then  ______________________________________________

Vague words the other pair found: _______________________
```

For the safe range, the edge case is the limit itself: is 30 °C still allowed? Your rule must
answer it.

## Swap and mark

Give your card to the next pair. They read it and circle every word that two people could understand
differently, for example:

| Vague | Ask instead |
| --- | --- |
| quickly, soon | within how many seconds or minutes? |
| valid, safe, normal | which values exactly, limits included? |
| usually, normally | and when not? Then it is a second rule. |
| at night | from when to when, and is 06:00 still night? |
| an error is shown | what does the caller get, and what stays unchanged? |

Get your card back and fix the circled words.

## Done when

- [ ] Your card has two EARS rules, each with one `shall`.
- [ ] One rule has three scenarios: normal, edge and error case, with real values.
- [ ] The other pair found at least one vague word, and you replaced it.
- [ ] You keep the card: in [5. Refine](05-refine.md) you compare it with the agent's draft.

Next: [5. Refine a ticket](05-refine.md)
