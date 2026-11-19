# Die eigene Software Factory — Workshop Presentation

LaTeX/Beamer slides for the two-day workshop "AI-Driven Software Development – Die eigene Software Factory".
Look and structure follow the workshop 1 deck. Slides are in English, speaker notes in German.

## Build

Requires TeX Live with `pdflatex`, the `metropolis` Beamer theme, `roboto` and `fontawesome5`.

```bash
cd presentation
./build.sh                 # handout, no overlays → build/presentation.pdf
./present.sh --build       # with notes on a second screen, opens pympress / pdfpc
```

Manual build:

```bash
pdflatex -output-directory=build presentation.tex
pdflatex -output-directory=build presentation.tex   # second pass for page numbers
```

## Agenda covered

| Day | Time | Session | File |
|---|---|---|---|
| 1 | 08:30 | Welcome, goals, framework tour | `content/01_title.tex` |
| 1 | 09:00 | Software factories 2026, station map | `content/02_software-factories.tex` |
| 1 | 10:45 | Building stations with the Copilot SDK | `content/03_copilot-sdk-stations.tex` |
| 1 | 13:00 | Station 1: Refinement | `content/04_station-refinement.tex` |
| 1 | 14:45 | Station 2: Planning (spec-driven development) | `content/05_station-planning.tex` |
| 1 | 16:00 | Station 3: Implementation, overnight run | `content/06_station-implementation.tex` |
| 2 | 08:30 | Factory morning report | `content/07_morning-report.tex` |
| 2 | 09:00 | Scaling implementation onto TeamCity | `content/08_teamcity-executor.tex` |
| 2 | 10:45 | Station 4: Verification | `content/09_station-verification.tex` |
| 2 | 13:00 | Station 5: Risk-based AI review | `content/10_station-review.tex` |
| 2 | 14:15 | End-to-end factory run | `content/11_end-to-end.tex` |
| 2 | 15:30 | Factory control room | `content/12_control-room.tex` |
| 2 | 16:30 | Presentation & feedback | `content/closing.tex` |

## Exercises

Hands-on slides point to these branches (not created yet):

| # | Branch | Session |
|---|---|---|
| 01 | `ex-01-station-map` | Station map & autonomy levels |
| 02 | `ex-02-station-template` | Station template, guardrail hook, prompt eval |
| 03 | `ex-03-refinement` | Refinement station with hidden scenarios |
| 04 | `ex-04-planning` | Planning station & context bundle |
| 05 | `ex-05-implementation` | Implementation station & overnight run |
| 06 | `ex-06-morning-report` | Morning report & station fix |
| 07 | `ex-07-teamcity-executor` | TeamCity executor |
| 08 | `ex-08-verification` | Verification station |
| 09 | `ex-09-review` | Risk-based review station |
| 10 | `ex-10-end-to-end` | End-to-end run |
| 11 | `ex-11-control-room` | Threat table, metrics & rollout plan |

## Further reading

- Simon Willison: StrongDM's software factory; on Dan Shapiro's five levels
- Stanford CodeX: Built by agents, tested by agents, trusted by whom?
- Softtek: Dark software factories — who does what
- Kacharov: The lights were never off
- [GitHub Spec Kit](https://github.com/github/spec-kit) · [OpenSpec](https://github.com/Fission-AI/OpenSpec) · [GitHub Copilot SDK](https://github.com/github/copilot-sdk)
- [Copilot CLI programmatic reference](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-programmatic-reference)
