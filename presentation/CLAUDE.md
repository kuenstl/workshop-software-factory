# Workshop Presentation

An HTML slide deck (Claude Slides artifact) at https://claude.ai/artifact/8TrqVPFzjo9cz2XPGCUcVC. `project/` is its source.

- Change or add a slide in `project/slides/<id>.html`, and list new slides in `project/deck.json` (`order`).
- Shared styling goes in `project/deck.css`. It follows the kuenstl.net design system (see the kuenstl/webpage repo's DESIGN.md).
- Speaker notes are plain German text in one `<aside>`, as the slide's last child.
- To update the live deck, publish the changed files to the artifact URL with `root` set to this folder.
- Do not reintroduce harness engineering as a topic.
- The repo keeps no hidden slides: the appendix and the sailboat clustering result (`sailboat-result`) were removed. The live deck may still hold them; do not copy them back.
- `your-own-software-factory.pdf` is rendered from the live deck (one page per slide in `project/`, fragments shown, notes left out). Render it again when slides change, so the PDF and `project/` stay the same.
