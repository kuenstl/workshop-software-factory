#!/usr/bin/env bash
set -euo pipefail

OUTDIR=build

mkdir -p "$OUTDIR"

echo "Building presentation (pass 1)..."
pdflatex -output-directory="$OUTDIR" -jobname="presentation" presentation-handout.tex

echo "Building presentation (pass 2 — cross-references)..."
pdflatex -output-directory="$OUTDIR" -jobname="presentation" presentation-handout.tex

echo "Done → $OUTDIR/presentation.pdf"
