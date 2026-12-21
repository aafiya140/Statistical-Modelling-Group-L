# Question 1: Are training load, previous injuries and player characteristics
# associated with the probability of a player being injured?
# Data: league_players.csv (620 players, 24 clubs)
# In RStudio: Session > Set Working Directory > To Source File Location
# (league_players.csv must be in the same folder as this script)

# ---- 0. Packages (installed automatically if missing) -------------------
for (pkg in c("lme4", "pROC")) {
  if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)
}
library(lme4)
library(pROC)

# ---- 1. Data ------------------------------------------------------------
players <- read.csv("league_players.csv")
players$team <- factor(players$team)
players$position <- factor(players$position, levels = c("DEF", "FWD", "MID", "GK"))
table(players$injured)
prop.table(table(players$injured))

# ---- 2. Final model -----------------------------------------------------
# Chosen in Weeks 3-4 (BMI and minutes played dropped, AIC lower)
final <- glm(injured ~ age + prev_injuries + training_load,
             family = binomial, data = players)
summary(final)

# Odds ratios with 95% profile-likelihood confidence intervals
round(exp(cbind(OR = coef(final), confint(final))), 3)

# ---- 3. Does position add anything? (Week 8) ----------------------------
m_pos <- update(final, . ~ . + position)
anova(final, m_pos, test = "Chisq")
AIC(final, m_pos)

# ---- 4. Interaction: training load x position ---------------------------
m_int <- glm(injured ~ age + prev_injuries + training_load * position,
             family = binomial, data = players)
anova(m_pos, m_int, test = "Chisq")
AIC(m_pos, m_int)

# Training load odds ratio within each position
b <- coef(m_int)
slopes <- c(DEF = 0,
            FWD = b[["training_load:positionFWD"]],
            MID = b[["training_load:positionMID"]],
            GK  = b[["training_load:positionGK"]]) + b[["training_load"]]
round(exp(slopes), 3)

# ---- 5. Club effect: random intercept for team --------------------------
m_club <- glmer(injured ~ age + prev_injuries + training_load + (1 | team),
                family = binomial, data = players, nAGQ = 25)
VarCorr(m_club)                       # between-club variance (0 = singular fit, expected)

lrt <- max(0, as.numeric(2 * (logLik(m_club) - logLik(final))))
p_club <- if (lrt < 1e-6) 1 else 0.5 * pchisq(lrt, df = 1, lower.tail = FALSE)
c(LRT = lrt, p = p_club)              # halved p-value: variance is on the boundary
AIC(final, m_club)
round(cbind(no_club = exp(coef(final)), with_club = exp(fixef(m_club))), 3)

# ---- 6. Goodness of fit: Hosmer-Lemeshow (10 groups) --------------------
hl_test <- function(model, g = 10) {
  y <- model$y
  p <- fitted(model)
  grp <- cut(p, breaks = unique(quantile(p, probs = seq(0, 1, length.out = g + 1))),
             include.lowest = TRUE)
  obs <- tapply(y, grp, sum)
  ex  <- tapply(p, grp, sum)
  n   <- tapply(y, grp, length)
  stat <- sum((obs - ex)^2 / (ex * (1 - ex / n)))
  df <- length(obs) - 2
  list(statistic = stat, df = df,
       p.value = pchisq(stat, df, lower.tail = FALSE),
       table = round(cbind(n, observed = obs, expected = ex), 1))
}
hl_test(final)

# ---- 7. Binned residual plot (Figure) -----------------------------------
p <- fitted(final)
r <- players$injured - p
bins <- cut(p, breaks = unique(quantile(p, probs = seq(0, 1, length.out = 11))),
            include.lowest = TRUE)
bin_p  <- tapply(p, bins, mean)
bin_r  <- tapply(r, bins, mean)
bin_n  <- tapply(r, bins, length)
bin_se <- sqrt(bin_p * (1 - bin_p) / bin_n)

png("Q1_binned_residuals.png", width = 900, height = 650, res = 120)
plot(bin_p, bin_r, pch = 19, ylim = range(c(-2 * bin_se, 2 * bin_se, bin_r)),
     xlab = "Average fitted probability of injury", ylab = "Average residual",
     main = "Binned residuals for the injury model")
lines(bin_p, 2 * bin_se, lty = 2); lines(bin_p, -2 * bin_se, lty = 2)
abline(h = 0)
dev.off()

# ---- 8. Influential players: Cook's distance (Figure) -------------------
cooks <- cooks.distance(final)
png("Q1_cooks_distance.png", width = 900, height = 650, res = 120)
plot(cooks, type = "h", xlab = "Player (row)", ylab = "Cook's distance",
     main = "Cook's distance for the injury model")
dev.off()
head(sort(cooks, decreasing = TRUE), 5)

# Refit without the five most influential players
top5 <- as.integer(names(head(sort(cooks, decreasing = TRUE), 5)))
refit <- update(final, data = players[-top5, ])
round(cbind(all_players = exp(coef(final)), without_top5 = exp(coef(refit))), 3)

# ---- 9. Predictive ability: AUC -----------------------------------------
auc(roc(players$injured, fitted(final), quiet = TRUE))