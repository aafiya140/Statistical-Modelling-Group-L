## Week 4- Bionmail logistic regression

### Introduction:

I investigated whether Ashford's probability of winning was influenced by match location and opponent ranking. The data set consisted of 46 matches, with 23 played at home and 23 played away.


### Data preparation 

I initially used $$head()$$, $$str()$$ and $$summary()$$ to examine the dataset and check that the variables were in the appropriate format.

I created a binary response variable using $$ifelse()$$, assigning 1 when Ashford scored more goals than they conceeded and 0 otherwise. Draws and losses were grouped togather because the objective was to investiagte the probability of winning. 

Using $$table()$$, I identified 22 wins and 24 non-wins.

### Fitting the model 

I choose binomial logistic regression because the response variable had two possible outcomes.Both match location and opponent ranking were included to investigate their individual associations with wining while controlling for other variable. 

Opponent ranking was treated as a numerical variable to estimate how much one place increase in ranking affected the log odds of winning.

<img width="700" height="137" alt="1E2CB3F9-221E-4776-9019-6F6FDDB070A7" src="https://github.com/user-attachments/assets/8e080bc6-7b1c-44c1-9e55-5a4a0be8b510" />

Playing at home had a statistically significant positive association with winning (p= 0.018). The coefficient of 1.587 indicates the estimated odds of winning at home were approximately 4.89 times those of winning away, holding opponent ranking constant. 

### Confidence intervals

I calculated 95% confidence intervals using $$confint()$$ to assess the precision of the estimated coefficients and the uncertainty surrounding each explanatory variable.

<img width="700" height="137" alt="3E460644-8258-4410-9522-801039D61174" src="https://github.com/user-attachments/assets/934f4c95-e115-4865-a43e-d08da5ffc9a8" />

The confidence interval for playing at home excludes zero, supporting its statistically significant association with winning. However, the relatively wide interval suggest uncertainty surrounding the magnitude of the home advantage.

The confidence interval for opponent ranking includes zero, providing insufficient evidence of statistically significant association of the 5% level.

### Model selection 

I used $$drop1()$$ with a chi-squared test to investigate whether removing individual explanatory variables significantly reduced the model’s fit. This allowed me to assess whether a simpler model would be appropriate.

I subsequently fitted a reduced model containing only opponent ranking to investigate whether match location provided additional explanatory power. 


<img width="700" height="206" alt="2C4B2D32-A17B-4712-A90B-A3E23B1534FF" src="https://github.com/user-attachments/assets/530891a9-c168-426f-bcc4-96cbc13f0227" />

Removing match location increased the residual deviance by 6.152 (p=0.013), indicating statistically significant deterioration in model fit.

Furthermore, the full reduced model produced a lower AIC of 60.41 compared with 64.56 for the reduced model. Therefore, I preferred the full model because it provided a better balance between model fit and complexity.

### Reduced model 

I fitted a reduced model contains only opponent ranking to investigate whether a simpler model could adequately explain the probability of winning without accounting for match locations.

The estimated coefficient for opponent raking was 0.077, suggesting a positive association between numerical opponent raking and the probability of wining. However, this relationship was statistically insignificant at the 5% level (p= 0.087).

I subsequently conducted a likelihood ratio test to determine whether opponent ranking alone significantly improved the model compared with an intercept-only model. The resulting p-value of 0.077 provided insufficient evidence that opponent ranking alone significantly improved model fit.


### Conclusion:

The analysis suggests that match location is an important predictor of Ashford’s probability of winning, with the estimated odds of winning at home being approximately 4.89 times those of winning away, holding opponent ranking constant. Although opponent ranking demonstrated a ostive association with winning, it was statistically significant at the 5% level in both models. The full model was therefore preferred over the reduced model due to its lower AIC and the significant deterioration in mole fit following the removal of match location. 



