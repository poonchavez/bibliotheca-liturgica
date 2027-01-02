# Build PDFs with XeLaTeX. The post-build hook publishes only the Novus Ordo
# PDFs; the script checks the source path before copying either edition.
use Cwd qw(abs_path);
use File::Basename qw(dirname);
my $repo_root = abs_path(dirname(__FILE__));
$pdf_mode = 5;
# LaTeX Workshop may append its own -pdf flag. Keep that mode on XeLaTeX too.
$pdflatex = 'xelatex %O %S';
$do_cd = 1;
$success_cmd = 'sh "' . $repo_root . '/scripts/publish-novus-ordo-pdf.sh" "%D" "%T"';
