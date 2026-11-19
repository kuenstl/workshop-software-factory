#!/usr/bin/env bash
set -euo pipefail

OUTDIR=build
PDF="$OUTDIR/presentation-notes.pdf"
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --build|-b) FORCE=1 ;;
    *) echo "Usage: $0 [--build|-b]"; exit 1 ;;
  esac
done

mkdir -p "$OUTDIR"

if [[ $FORCE -eq 1 || ! -f "$PDF" ]]; then
  echo "Building presentation with notes (pass 1)..."
  pdflatex -output-directory="$OUTDIR" presentation-notes.tex

  echo "Building presentation with notes (pass 2 — cross-references)..."
  pdflatex -output-directory="$OUTDIR" presentation-notes.tex

  echo "Built → $PDF"
else
  echo "Using existing $PDF (pass --build to rebuild)"
fi

if command -v pympress &>/dev/null; then
  exec env \
    -u GTK_PATH \
    -u GTK_EXE_PREFIX \
    -u GDK_PIXBUF_MODULEDIR \
    -u GDK_PIXBUF_MODULE_FILE \
    -u GIO_MODULE_DIR \
    -u GTK_IM_MODULE_FILE \
    -u LOCPATH \
    -u GSETTINGS_SCHEMA_DIR \
    XDG_DATA_DIRS="${XDG_DATA_DIRS_VSCODE_SNAP_ORIG:-/usr/local/share:/usr/share:/var/lib/snapd/desktop}" \
    XDG_DATA_HOME="$HOME/.local/share" \
    pympress --notes right "$PDF"
elif command -v pdfpc &>/dev/null; then
  exec pdfpc "$PDF"
elif command -v evince &>/dev/null; then
  exec evince "$PDF"
elif command -v xdg-open &>/dev/null; then
  exec xdg-open "$PDF"
else
  echo "No presenter found. Install pympress:  pip install pympress"
  exit 1
fi
