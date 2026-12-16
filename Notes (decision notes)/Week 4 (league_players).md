## Week 4: Factors Associated with Injury Among League Players 
**Introduction**

This report uses logistic regression to investigate factors associated with injury among 
620 league football players, 115 (18.5%) of whom were injured. The analysis initially 
considers age, previous injuries and body mass index (BMI), before investigating 
whether minutes played and training load provide additional explanatory value. The aim 
is to identify which variables are associated with injury and select an appropriate final 
model. As the data are observational, the results describe associations rather than 
causal effects. 

**Exploratory Data Analysis**

Injury rates increased with previous injury history, rising from 10.8% among players with 
no previous injuries to 42.9% among those with four. Injury rates also tended to be 
higher at greater training loads, although the pattern was not strictly increasing. Rates 
ranged from 11.3% at training load level 2 to approximately 26% at levels 4 and 5. These 
patterns suggest that previous injuries and training load may be important predictors of 
injury. However, only 20 players were in training load category 1, so its injury rate should 
be interpreted cautiously. 
Initial Model 

A binomial generalised linear model (GLM) with a logit link was fitted using age, previous 
injuries and BMI. Since injury status is binary, each player's outcome was modelled as 
(𝑌𝑖 ∼ Bernoulli(𝑝𝑖)),where(𝑝𝑖) represents the probability of injury. The logit link ensures 
fitted probabilities lie between zero and one, with the linear predictor: 

<img width="295" height="48" alt="image" src="https://github.com/user-attachments/assets/1ff87c59-e693-4091-8384-f0bcd4a58bd5" />


Residual deviance fell from 594.71 for the intercept-only model to 547.20, a reduction 
of 47.51 on 3 degrees of freedom A likelihood ratio test confirmed that the three 
predictors together significantly improved on the intercept-only model (p less than 
0.001). 
Age was positively associated with injury (OR = 1.12, 95% CI [1.05, 1.18], p less than 
0.001): each additional year was associated with approximately 11.6% higher odds of 
injury. Previous injuries were also positively associated (OR = 1.69, 95% CI [1.41, 2.02], 
p less than 0.001), with each additional injury associated with approximately 68.5% 
higher odds. BMI was not statistically significant (OR = 0.94, 95% CI [0.82, 1.08], p = 
0.418), providing insufficient evidence of an association once age and injury history are 
controlled for. 

**Model Selection**

Likelihood ratio tests showed that age (LRT = 14.836, p less than 0.001) and previous 
injuries (LRT = 33.23, p less than 0.001) each contributed significantly, while removing 
BMI did not significantly worsen the model (LRT = 0.657, p = 0.418). Removing BMI also 
lowered the AIC from 555.20 to 553.86, so the model was refitted with age and previous 
injuries only. 

**Extending the Model**

Minutes played and training load were then added. Training load is scored from 1 to 5, 
so one unit represents one step on that scale. The AIC fell from 553.86 to 548.97, and 
the two additional variables together significantly improved the model (LRT = 8.889 on 2 
degrees of freedom, p = 0.012). 
Training load was significant (OR = 1.36, p = 0.006), corresponding to approximately 
36% higher odds of injury per unit. Minutes played was not statistically significant (p = 
0.586). Per 1,000 additional minutes, its odds ratio was 1.09 (95% CI [0.80, 1.49]). This 
interval is wide, so the data are inconclusive about minutes played rather than 
demonstrating no effect. This interval is wide and includes 1, so the data are 
inconclusive about an association with minutes played rather than demonstrating no 
effect. 

Removing minutes played did not significantly worsen the model (LRT = 0.298, p = 
0.585) and lowered the AIC from 548.97 to 547.27. Therefore, minutes played was 
excluded from the final model. 
Final Model and Conclusion 

**Final model and Conclusion**

The final model included age, previous injuries and training load, all statistically 
significant. Age was associated with an 11.1% increase in the odds of injury per 
additional year (OR = 1.11, 95% CI [1.05, 1.18], p less than 0.001). Each additional 
previous injury was associated with a 66.7% increase in the odds of injury (OR = 1.67, 
95% CI [1.40, 2.00], p less than 0.001). Training load was also positively associated with 
injury, with each additional unit corresponding to a 37.7% increase in the odds of injury 
(OR = 1.38, 95% CI [1.11, 1.71], p = 0.004). Of the models compared, this one had the 
lowest AIC (547.27) 

In this dataset, injury odds are associated with age, injury history and training load, with 
no clear evidence of an association with match minutes. 
Limitations. Minutes played may partly result from injury, since injured players miss 
matches. Linear effects of age and training load on the log-odds of injury were assumed 
but not tested. Player position was also not examined.
