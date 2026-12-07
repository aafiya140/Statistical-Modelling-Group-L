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





