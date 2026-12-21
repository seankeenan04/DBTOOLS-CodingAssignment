# Amazon review analysis: exploratory script
# Seán Keenan, SB106 Digital Business Tools, DCU (2024)

# Clean up the work environment
rm(list = ls())

# Load the Amazon dataset (imported through the RStudio interface as Amazon_data)

# View the structure of the dataset
str(Amazon_data)
summary(Amazon_data)

# Simple histograms
hist(Amazon_data$Stars,20)
hist(Amazon_data$Helpfulness,15)
hist(Amazon_data$`Total Helpful Votes Received`,50)


# Better-looking histograms for each variable
library(ggplot2)
# Amazon Stars
qplot(Amazon_data$Stars, 
      main="Histogram for Stars ",geom="histogram",
      xlab = "Stars received in each review",
      ylab = "Count",
      col=I("red"),
      fill=I("pink"), binwidth=0.5)

# Helpfulness
qplot(Amazon_data$Helpfulness, 
      main="Histogram for Helpfulness ",geom="histogram",
      xlab = "Helpfulness votes received in each review",
      ylab = "Count",
      col=I("red"),
      fill=I("white"), binwidth=4)

# Total Helpful Votes Received
qplot(Amazon_data$`Total Helpful Votes Received`, 
      main="Histogram for Total Helpful Votes Received",geom="histogram",
      xlab = "Total Helpful Votes Received",
      ylab = "Count",
      col=I("red"),
      fill=I("orange"), binwidth=10)


############## Basic model fitting ###############
# Linear regression: response = Helpfulness, predictor = Stars
model.amazon01<-lm(formula = Helpfulness ~ Stars,
                  data = Amazon_data)

summary(model.amazon01)


# Linear regression: response = Helpfulness,
# predictors = Stars + Total Helpful Votes Received
model.amazon02<-lm(formula = Helpfulness ~ Stars + `Total Helpful Votes Received`,
                   data = Amazon_data)

summary(model.amazon02)


############## Filter the dataset ###############

# Reviews with zero helpfulness
Amazon_data_bad<-subset(Amazon_data,Helpfulness==0)

# Reviews with non-zero helpfulness
Amazon_data_good<-subset(Amazon_data,Helpfulness!=0)


############## Model fitting on the filtered data ###############
# Linear regression: response = Helpfulness, predictor = Stars
model.amazon01<-lm(formula = Helpfulness ~ Stars,
                   data = Amazon_data_good)

summary(model.amazon01)


# Linear regression: response = Helpfulness,
# predictors = Stars + Total Helpful Votes Received
model.amazon02<-lm(formula = Helpfulness ~ Stars + `Total Helpful Votes Received`,
                   data = Amazon_data_good)

summary(model.amazon02)
