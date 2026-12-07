# Week 8: Does playing position add to the injury model?
# Data: league_players.csv (620 players, 24 clubs)
# Part A: contingency table of position x injured (Weeks 6/8 methods)
# Part B: does position improve the group's logistic model (Weeks 3/4 methods)?
# Run from the shared project root, with league_players.csv in the root or in data/.

# ---- 0. Load data -------------------------------------------------------
# Use the folder this script is saved in as the working directory
# (works when the script is open in RStudio; skipped otherwise)
if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
  script_path <- rstudioapi::getSourceEditorContext()$path
  if (nzchar(script_path)) setwd(dirname(script_path))
}

if (file.exists("league_players.csv")) {
  path <- "league_players.csv"
} else if (file.exists("data/league_players.csv")) {
  path <- "data/league_players.csv"
} else {
  # Not found: pick the file by hand (a window will open)
  path <- file.choose()
}
players <- read.csv(path, header = TRUE)

# position is categorical; use DEF (the largest group) as the reference level
players$position <- factor(players$position, levels = c("DEF", "FWD", "MID", "GK"))
players$injured_f <- factor(players$injured, levels = c(0, 1),
                            labels = c("Not injured", "Injured"))

# ---- A. Contingency table: position x injured ---------------------------
tab <- table(players$position, players$injured_f)
tab                                  # observed counts
round(prop.table(tab, margin = 1), 3)  # injury rate within each position

# Test of independence (Pearson chi-squared)
chi <- chisq.test(tab)
chi                                  # X-squared, df = 3, p-value
chi$expected                         # check: all expected counts should exceed 5
round(chi$stdres, 2)                 # adjusted standardised residuals (cell-by-cell)

# Same test as a log-linear (Poisson) model: independence model for the 2-way table
tab_df <- as.data.frame(tab)
names(tab_df) <- c("position", "injured", "count")
loglin_indep <- glm(count ~ position + injured, family = poisson, data = tab_df)
# Residual deviance = likelihood-ratio statistic G^2 for independence (df = 3)
G2 <- deviance(loglin_indep)
G2
1 - pchisq(G2, df = df.residual(loglin_indep))   # p-value

# ---- B. Does position add to the group's logistic model? ---------------
# Group's selected model (Week 4): age + prev_injuries + training_load
m0 <- glm(injured ~ age + prev_injuries + training_load,
          family = binomial(link = "logit"), data = players)
# Same model plus position (3 extra parameters)
m1 <- glm(injured ~ age + prev_injuries + training_load + position,
          family = binomial(link = "logit"), data = players)

# Compare using a likelihood-ratio test (nested models) and AIC
anova(m0, m1, test = "Chisq")        # change in deviance on 3 df
AIC(m0, m1)                          # lower AIC is preferred

# Coefficients as odds ratios with 95% profile-likelihood confidence intervals
or_table <- cbind(OR = exp(coef(m1)), exp(confint(m1)))
round(or_table, 3)

# Wald p-values for each term in the larger model
round(summary(m1)$coefficients, 4)

# ---- C. Diagnostics for the larger model -------------------------------
# Pearson dispersion (should be close to 1 for a binary-response model fit)
sum(residuals(m1, type = "pearson")^2) / df.residual(m1)

# Influential observations (Cook's distance); flag, do not delete automatically
cooks <- cooks.distance(m1)
head(sort(cooks, decreasing = TRUE), 5)
plot(cooks, type = "h", main = "Cook's distance: injury model with position",
     xlab = "Observation", ylab = "Cook's distance")

# ---- D. Sample size check for goalkeepers -------------------------------
table(players$position)              # only 62 goalkeepers: limited power

# ---- E. Figure: injury rate by position with 95% confidence intervals ----
# Exact (Clopper-Pearson) intervals for each position's injury proportion
pos_levels <- levels(players$position)
rate <- sapply(pos_levels, function(p) mean(players$injured[players$position == p]))
ci <- sapply(pos_levels, function(p) {
  x <- players$injured[players$position == p]
  binom.test(sum(x), length(x))$conf.int
})
n_pos <- table(players$position)[pos_levels]

png("Week 8 injury rate by position.png", width = 900, height = 650, res = 120)
mids <- barplot(rate * 100, ylim = c(0, 50), col = "steelblue",
                names.arg = paste0(pos_levels, "\n(n = ", n_pos, ")"),
                ylab = "Players injured (%)",
                main = "Injury rate by position with 95% confidence intervals")
arrows(mids, ci[1, ] * 100, mids, ci[2, ] * 100,
       angle = 90, code = 3, length = 0.08, lwd = 2)
abline(h = mean(players$injured) * 100, lty = 2, col = "red")  # overall rate (18.5%)
dev.off()
round(rbind(rate = rate, lower = ci[1, ], upper = ci[2, ]), 3)
# Expected (Python check): DEF 0.157 (0.112-0.213), FWD 0.184 (0.123-0.259),
#   MID 0.189 (0.138-0.250), GK 0.274 (0.169-0.402)

# Values to check against (from an equivalent Python fit of the same data):
#   chi-squared = 4.379, df = 3, p = 0.223; G^2 = 4.109, df = 3, p = 0.250
#   Smallest expected count = 11.5
#   m0: deviance 539.27, AIC 547.27;  m1: deviance 536.53, AIC 550.53
#   LRT for position = 2.74 on 3 df, p = 0.433
#   Odds ratio GK vs DEF = 1.80 (Wald 95% CI 0.89 to 3.67)
# The profile-likelihood intervals from confint() will differ slightly from Wald.