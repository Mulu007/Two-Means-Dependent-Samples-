
install.packages("pastecs")
library(pastecs)
library(psych)

magn <- read.csv("dependent-samples.csv", header = TRUE)
magn
describe(magn)

# paired = TRUE tells R I am using dependent samples
# alternative means we are running a one sided hypothesis
dep.t.test <- t.test(magn$Before, magn$After, paired = TRUE, alternative = "l")
dep.t.test
