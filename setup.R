packageLoad <- function(packages) {
  for (pkg in packages) {
    if (!pkg %in% rownames(installed.packages())) {
      install.packages(pkg)
    }
    library(pkg, character.only = TRUE)
  }
}

# List of needed packages
packages <- c('tidyverse',
              'palmerpenguins',
              'lterdatasampler')

packageLoad(packages)
