# Workshop Presentation: Die eigene Software Factory

LaTeX/Beamer presentation built with pdflatex. Same theme and conventions as the
workshop 1 deck (`kuenstl/presentation-ai-software-dev`). Slides in English,
speaker notes (`\note{}`) in German.

## Build

Run from this folder (`presentation/`):

```bash
pdflatex -output-directory=build presentation.tex && pdflatex -output-directory=build presentation.tex
```

Output: `build/presentation.pdf`. `./build.sh` builds the handout (no overlays),
`./present.sh` builds the notes version and opens a presenter app.

### Fast single-frame iteration

Tag the frame under edit with `[label=current]` and uncomment
`\includeonlyframes{current}` after `\begin{document}`. Comment it out again
before the final full build.

## Structure

- `presentation.tex` — root file (metadata + `\input` list only)
- `style/workshop-theme.sty` — all styling; adds `\stationmap{n}`, `\sessiondivider{time}{title}{subtitle}{station}` and visible frame subtitles
- `content/01_title.tex` — title, recap, survey, goals, agenda, framework tour (Day 1 08:30)
- `content/02_software-factories.tex` — Software factories 2026, station map (09:00)
- `content/03_copilot-sdk-stations.tex` — Stations with the Copilot SDK, hooks, prompt evals (10:45)
- `content/04_station-refinement.tex` — Station 1 Refinement, hidden scenarios (13:00)
- `content/05_station-planning.tex` — Station 2 Planning, spec-driven development (14:45)
- `content/06_station-implementation.tex` — Station 3 Implementation, overnight run, Day 1 wrap-up (16:00)
- `content/07_morning-report.tex` — Day 2 morning report (08:30)
- `content/08_teamcity-executor.tex` — TeamCity executor (09:00)
- `content/09_station-verification.tex` — Station 4 Verification (10:45)
- `content/10_station-review.tex` — Station 5 Risk-based review (13:00)
- `content/11_end-to-end.tex` — End-to-end run (14:15)
- `content/12_control-room.tex` — Security, tokens, metrics, rollout (15:30)
- `content/closing.tex` — Presentations, takeaways, further reading, contact (16:30)
- `build/` — compiler output (gitignored)

## Rules

- Harness engineering (workshop 1 topic) is intentionally not covered.
- Hands-on slides link to `ex-NN-*` branches of `kuenstl/workshop-software-factory`; keep names in sync when the exercise branches are created.
