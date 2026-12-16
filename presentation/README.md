# Your Own Software Factory: workshop slides

The slides for the two-day workshop "Your Own Software Factory" (Die eigene Software Factory).

**Slides as PDF: [your-own-software-factory.pdf](your-own-software-factory.pdf)**

The PDF holds every slide of both days and the appendix, one page per slide, with every build step shown. The
speaker notes, the hidden slides and the sailboat clustering result are not in it. The HTML files in `project/` are the source the PDF is made from.

## Presenting

- Open the PDF in full-screen mode. Arrow keys move between slides.
- The speaker notes (German) live in each slide's `<aside>` in `project/slides/`. They are not in the PDF.
- There are 17 sections, one per agenda block plus the case studies (three companies and a summary of fifteen more), so you can jump straight to a session.
- Study results appear on the slides without company names. The sources, with names, are in the notes and on the trainer appendix slide "Sources". The exception is the case-study section "Factories in the field", which shows the company names.

## Source

The files in `project/` are the published source:

- `deck.json`: the slide order, the sections and the fonts
- `deck.css`: the visual style, taken from kuenstl.net (Josefin Sans and Source Sans 3, green #1F4D3A, square corners, the lattice band)
- `slides/<id>.html`: one slide per file, a single `<section>` with an `<aside>` for the notes

The slides are in English, as the course materials are. The notes are in German.

## Link to the workshop guide

Every hands-on slide (`section.handson`) links to the page of the [attendee guide](../guide/README.md) that
holds the steps, with a `.guide` block under the "Done when" box (full GitHub URL behind a short path).
The guide is GitHub-only (issues, pull requests, Actions); the theory slides keep Jira and Bitbucket as the
customer example. When you add or move a guide page, update the table "Which page belongs to which slide" in
`guide/README.md` and the slide's link. The speaker notes name the guide page in German on the last line.

## Style rules

- The canvas is 1920 × 1080, sized for a large TV: body text is 36px, and no text is smaller than 26px.
- Content slides use: eyebrow, `h2`, content, footer (`.foot`), then `<aside>`.
- Session dividers (`section.divider`) open with a lattice band; give each band's SVG pattern a unique id.
- Hands-on slides (`section.handson`) hold the steps, the exercise branch (`.branch`) and a "Done when" box (`.done`).
- The station map (`.map`) marks the current station with `.box.on`.
