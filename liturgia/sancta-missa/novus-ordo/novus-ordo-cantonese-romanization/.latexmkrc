# LaTeX Workshop runs latexmk from this document directory. Load the shared
# repository config so the default latexmk command uses XeLaTeX and publishes
# the finished PDF to the documents directory.
do '../../../../.latexmkrc'
  or die "Could not load repository .latexmkrc: $@ $!";
