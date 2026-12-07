## Week 4- Bionmial logistic regression

### Introduction:

I invesitaged whether Ashford's probability of winning was deinfluenced by match location and oponent ranking. The data set consisted of 46 matches, with 23 played at home and 23 played away.


### Data preparation 

I initially used $$head()$$, $$str()$$ and $$summary()$$ to examine the dataset and check that the variables were in the appropriate format.

I created a binary response variable using $$ifelse()$$, assigning 1 when Ashford scored more goals than they conceeded and 0 otherwise. Draws and losses were grouped togather because the objective was to investiagte the probability of winning. 

Using $$table()$$, I identified 22 wins and 24 non-wins.

### Fitting 
