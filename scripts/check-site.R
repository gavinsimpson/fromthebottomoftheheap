#!/usr/bin/env Rscript

# Validate the already-rendered site, running each test in its own R session.
options(warn = 2)
for (path in c(
  "tests/test-posts.R",
  "tests/test-feeds.R",
  "tests/test-build.R",
  "tests/test-publications.R",
  "scripts/validate-site.R"
)) {
  message("Checking ", path)
  status <- system2("Rscript", shQuote(path))
  if (!identical(status, 0L)) stop("Check failed: ", path)
}
status <- system2("python3", "tests/test-import-disqus.py")
if (!identical(status, 0L)) stop("Disqus importer tests failed")
message("All site checks passed.")
