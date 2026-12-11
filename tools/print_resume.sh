#!/bin/sh
# Print resume.html to the one-page Itak_Choi_Resume.pdf that the resume page offers for download.
# Run from the website folder after editing resume.html:  sh tools/print_resume.sh
# Needs Google Chrome; pdfinfo (brew install poppler) confirms the page count.

"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
  --no-pdf-header-footer --virtual-time-budget=6000 \
  --print-to-pdf="$PWD/Itak_Choi_Resume.pdf" "file://$PWD/resume.html" 2>/dev/null
pdfinfo Itak_Choi_Resume.pdf | grep Pages
