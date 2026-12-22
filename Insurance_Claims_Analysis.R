policies <- 1000
claims <- 169
losses <- 1315370

frequency <- claims / policies
severity <- losses / claims
pure_premium <- frequency * severity

frequency
severity
pure_premium

expense_ratio <- 0.20
profit_margin  <- 0.05

annual_premium <- pure_premium / (1 - expense_ratio - profit_margin)

annual_premium

library(readxl)

insurance <- read_excel(file.choose(), sheet = "Policy Data")

#Portfolio summary

total_policies <- nrow(insurance)
total_exposure <- sum(insurance$Exposure)
total_claims <- sum(insurance$Claims)
total_losses <- sum(insurance$'Claim Costs')

total_policies
total_exposure
total_claims
total_losses

#Actuarial metrics

frequency <- total_claims / total_exposure
severity <- total_losses / total_claims
pure_premium <- total_losses / total_exposure

frequency
severity
pure_premium

#Descriptive statistics

mean(insurance$Age)
median(insurance$Age)
sd(insurance$Age)
min(insurance$Age)
max(insurance$Age)

summary(insurance)

# Risk group analysis

table(insurance$'Risk Group')

aggregate(Claims ~ `Risk Group`,
          data = insurance,
          FUN = mean)

#Accident history analysis

accident_analysis <- aggregate(
  Claims ~ `Prior Accidents`,
  data = insurance,
  FUN = mean)

accident_analysis

barplot(
  accident_analysis$Claims * 100,
  names.arg = accident_analysis$`Prior Accidents`,
  col = "steelblue",
  main = "Claim Frequency by Prior Accidents",
  xlab = "Prior Accidents",
  ylab = "Claim Frequency (%)"
)

#Age analysis

insurance$Age_Group <- ifelse(
  insurance$Age < 25,
  "Under 25",
  "25 and Older")

age_analysis <- aggregate(
  Claims ~ Age_Group,
  data = insurance,
  FUN = mean)

age_analysis

#Mileage analysis

insurance$Mileage_Group <- ifelse(
  insurance$`Annual Mileage` > 18000,
  "High Mileage",
  "Standard Mileage")

mileage_analysis <- aggregate(
  Claims ~ Mileage_Group,
  data = insurance,
  FUN = mean)

mileage_analysis

#Split data

set.seed(123)

training_rows <- sample(1:nrow(insurance), 800)

training <- insurance[training_rows, ]

testing <- insurance[-training_rows, ]

dim(training)
dim(testing)

#Logistic regression model

model <- glm(
  Claims ~ Age + `Annual Mileage` + `Prior Accidents`,
  data = training,
  family = binomial
)

summary(model)

#Predict claim probabilities

testing$Predicted_Probability <- predict(
  model,
  newdata = testing,
  type = "response"
)

head(testing$Predicted_Probability)

#Model evaluation

actual_frequency <- mean(testing$Claims)

predicted_frequency <- mean(testing$Predicted_Probability)

actual_frequency
predicted_frequency

brier_score <- mean(
(testing$Claims - testing$Predicted_Probability)^2
)

brier_score

baseline_probability <- mean(training$Claims)

baseline_score <- mean(
  (testing$Claims - baseline_probability)^2
)

baseline_score
brier_score

#Improved risk group model

model2 <- glm(
  Claims ~ `Risk Group`,
  data = training,
  family = binomial
)

summary(model2)

testing$Prediction2 <- predict(
  model2,
  newdata = testing,
  type = "response"
)

brier_score2 <- mean(
  (testing$Claims - testing$Prediction2)^2
)

baseline_score
brier_score
brier_score2

#Final model comparison

results <- data.frame(
  Model = c("Baseline", "Original GLM", "Risk Group GLM"),
  Brier_score = c(baseline_score, brier_score, brier_score2)
)

results

barplot(
  results$Brier_score,
  names.arg = results$Model,
  col = c("gray", "steelblue", "darkgreen"),
  main = "Insurance Model Performance",
  ylab = "Brier Score",
  ylim = c(0, 0.16)
)

#Export project results

write.csv(results, "Model_Comparison.csv",
          row.names = FALSE)

write.csv(testing, "Claim_Predictions.csv",
          row.names = FALSE)

getwd()