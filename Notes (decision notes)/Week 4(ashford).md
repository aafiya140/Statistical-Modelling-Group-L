## Week 4- Bionmial logistic regression

### Introduction:

I invesitaged whether Ashford's probability of winning was deinfluenced by match location and oponent ranking. The data set consisted of 46 matches, with 23 played at home and 23 played away.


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

I used $$drop1()$$ with a ch-squared test to investigate whether removing individual explanatory variables significantly reduced the model’s fit. This allowed me to assess whether a simpler model would be appropriate.

I subsequently fitted a reduced model containing only opponent ranking to investigate whether match location provided additional explanatory power. 


<img width="700" height="206" alt="2C4B2D32-A17B-4712-A90B-A3E23B1534FF" src="https://github.com/user-attachments/assets/530891a9-c168-426f-bcc4-96cbc13f0227" />

Removing match location increased the residual deviance by 6.152 (p=0.013), indicating statistically significant deterioration in model fit.

Futhermore, the full reduced 


