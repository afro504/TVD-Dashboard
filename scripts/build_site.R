# Run from project root. Render ONLY index to avoid overwriting imported reports.
if (!file.exists("index.Rmd")) stop("Run from project root")
dir.create("docs", showWarnings=FALSE)
rmarkdown::render("index.Rmd", output_format="html_document", output_options=list(self_contained=TRUE, css="style.css", theme="flatly"), output_file="index.html", output_dir="docs", envir=new.env(parent=globalenv()))
file.create("docs/.nojekyll")
