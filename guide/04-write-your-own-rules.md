# 4. Write your own rules: EARS and Gherkin by hand

Write one set of rules yourself before the agent does, so you can judge its draft in
[5](05-refine.md). Pairs, on a card, no laptop, 10 minutes.

**Your feature:** your team's own idea, or ACME-102: *reject target temperatures outside 5 °C to 30 °C.*

## 1. Two rules in EARS

One sentence per rule, one `shall`, real numbers and units. Pick the keyword that fits:

| Kind | Template | Example |
| --- | --- | --- |
| Always | The `<system>` shall `<response>`. | The thermostat shall save every target change. |
| Event | **When** `<trigger>`, the `<system>` shall … | When the status screen opens, the thermostat shall show the firmware version. |
| State | **While** `<state>`, the `<system>` shall … | While it is 22:00–05:59, the thermostat shall lower the target by 3 °C. |
| Error | **If** `<condition>`, **then** the `<system>` shall … | If a target is below 5 °C or above 30 °C, then the thermostat shall reject it. |
| Option | **Where** `<feature is on>`, the `<system>` shall … | Where holiday mode is on, the schedule shall use 12 °C. |

## 2. Three examples in Gherkin

For one of your rules: a **normal**, an **edge** and an **error** case. Real values, one action, no
class names.

```gherkin
Scenario: A target above the safe range is rejected
  Given a target of 20 °C
  When the user sets 31 °C
  Then the change is rejected
  And the target stays 20 °C
```

The edge case is the limit itself: is 30 °C still allowed? Your rule must answer it.

## 3. Swap and mark

Give the card to the next pair. They circle every word two people could read differently:

| Vague | Ask instead |
| --- | --- |
| quickly, soon | within how many seconds? |
| valid, safe, normal | which values, limits included? |
| usually | and when not? That is a second rule. |
| at night | from when to when? Is 06:00 night? |
| an error is shown | what does the user get, what stays unchanged? |

Take your card back and fix the circled words.

## Done when

- [ ] Two EARS rules, each with one `shall`.
- [ ] Three scenarios for one rule: normal, edge, error.
- [ ] One vague word found by the other pair, and fixed.
- [ ] Keep the card: you compare it with the agent's draft in [5](05-refine.md).

Next: [5. Refine a ticket](05-refine.md)
