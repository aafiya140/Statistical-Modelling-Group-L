# Week 10- Did Ashford get better match results at home?

## Preparing the data and choosing the model 

I analysed 46 Ashford matches, split equally between home and away. I used the difference between goals scored and conceded to classify each match as a loss, draw or win. The observed counts show that Ashford won 15 of 23 home matches (65%) and 7 of 23 away matches (30%).

<img width="628" height="290" alt="919A8265-3DE7-4533-B27E-235E384E1A37" src="https://github.com/user-attachments/assets/c262fb89-a3b8-4a72-9230-ab50dbfef48e" />

A binary model for wins would group draws and losses together. I fitted an **ordinal logistic regression** because it retains all three outcomes and uses their natural ordering: loss, draw, then win. I used away matches as the reference category and included opponent rank so I could compare Ashford’s home and away results against opponents of the same rank.

## Does venue improve the model?

I used ‘anova()’ to compare the full model, which included venue and opponent rank, with a reduced model using opponent rank alone. Adding venue reduced the residual deviance from 90.50 to 82.87. The likelihood-ratio test gave $$\chi^2(1) = 7.63$$ and $p=0.0058$$, supporting the inclusion of venue. 

<img width="2126" height="395" alt="DABDD269-9A92-4FB1-9A6A-98E1A37C8B5E" src="https://github.com/user-attachments/assets/db7e86a2-8b13-4ed5-8f62-0b686e8fdf65" />


I exponentiated the home coefficient to obtain an **odds ratio of 5.25**. At the same opponent rank, Ashford’s estimated odds of a better result weren’t times as high at home as away. The **95% Wald confidence interval was 1.54-17.94**. The interval lies above 1, but its width shows that the size of the home advantage is uncertain.

<img width="815" height="185" alt="0AD27183-3833-4F8F-9070-A6591492A1D7" src="https://github.com/user-attachments/assets/d7f65481-9739-46af-808e-195330ccbf33" />

## Checking the proportional-odds assumption 

The model assumes that each predictor has the same effect on the log-odds at both cut-offs in the ordered outcome. To check this informally, I fitted separate binary logistic regressions and compared their coefficients.  


| Predictor | Draw or win versus loss | Win versus draw or loss |
| --- | ---: | ---: |
| Home versus away | 2.01 | 1.59 |
| Opponent rank | 0.16 | 0.09 |

The home coefficients were positive in both comparisons, although they differed in size. The check shows a consistent direction for the home association. With 46 matches, it provides limited evidence about whether the effects are equal, so I interpret 5.25 as the common odds ratio estimated under the model’s assumption. 


## Predicted outcomes against a rank-12 opponent 

I held opponent rank fixed at 12 to illustrate how the predicted outcome distribution changes with venue. The predicted probability of a win was **64% at home and 26% away**, a difference of about  **39% points** using the unrounded estimates. Th predicted probability of a loss was **13% at home and 44% away**, while the predicted probability of a draw was **23% at home and 30% away**.

<img width="1600" height="960" alt="2D7C8682-9AB8-4F6E-B9BE-1F0C1BB1370A" src="https://github.com/user-attachments/assets/43c39fa1-1fc3-4342-9759-583f96bde015" />

*Figure 1. Predicted probabilities of a loss, draw and win for Ashford against a rank-12 opponent, estimates from the ordinal logistic regression.*


## Conclusion:

Ashford tended to get better results at home after accounting for opponent rank. Including venue improved model fit, and the predicted outcomes show how the estimated advantage changes the probabilities of a loss, draw or win. The wide confidence interval limits how precisely I can estimate the size of that advantage.  

