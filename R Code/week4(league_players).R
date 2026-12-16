
# -- Data ----------------------------------------------------------------------

league_players <- read.csv(file.choose())

head(league_players)
str(league_players)
summary(league_players)

nrow(league_players)
sum(league_players$injured == 1)
mean(league_players$injured) * 100


# -- Exploratory data analysis -------------------------------------------------

# Injury rates by number of previous injuries
table(league_players$prev_injuries, league_players$injured)

round(100 * prop.table(
  table(league_players$prev_injuries, league_players$injured), 1
)[, "1"], 1)

# Injury rates by training load
table(league_players$training_load, league_players$injured)

round(100 * prop.table(
  table(league_players$training_load, league_players$injured), 1
)[, "1"], 1)


# -- Initial logistic regression model ----------------------------------------

m1 <- glm(injured ~ age + prev_injuries + bmi,
          family = binomial(link = "logit"),
          data = league_players)

summary(m1)

# Compare with intercept-only model
m0 <- glm(injured ~ 1,
          family = binomial(link = "logit"),
          data = league_players)

anova(m0, m1, test = "Chisq")


# -- Model selection: removing BMI --------------------------------------------

drop1(m1, test = "Chisq")

m2 <- update(m1, . ~ . - bmi)

summary(m2)

# Likelihood ratio test comparing models
anova(m2, m1, test = "Chisq")

# Compare AIC
AIC(m1, m2)


# -- Extended model: adding minutes played and training load -------------------

m3 <- update(m2, . ~ . + minutes_played + training_load)

summary(m3)

# Compare extended model with previous model
anova(m2, m3, test = "Chisq")

# Test individual predictors
drop1(m3, test = "Chisq")

# Compare AIC
AIC(m2, m3)


# -- Final model: removing minutes played -------------------------------------

m_final <- update(m3, . ~ . - minutes_played)

summary(m_final)

# Compare final model with extended model
anova(m_final, m3, test = "Chisq")

# Compare AIC
AIC(m3, m_final)


# -- Odds ratios and confidence intervals ------------------------------------

# Initial model
exp(cbind(OR = coef(m1), confint(m1)))

# Extended model
exp(cbind(OR = coef(m3), confint(m3)))

# Final model
exp(cbind(OR = coef(m_final), confint(m_final)))


# -- Model diagnostics --------------------------------------------------------

# Standardised deviance residuals
r <- rstandard(m_final, type = "deviance")

# Residuals against fitted values and normal Q-Q plot
par(mfrow = c(1, 2))

plot(fitted(m_final), r,
     xlab = "Fitted values",
     ylab = "Standardised deviance residuals")

abline(h = 0, lty = 2)

qqnorm(r)
qqline(r, col = "red")

par(mfrow = c(1, 1))


# -- Leverage and influential observations ------------------------------------

# Hat values
hatvalues(m_final)

# Cook's distance
plot(cooks.distance(m_final),
     type = "h",
     xlab = "Observation",
     ylab = "Cook's distance")
