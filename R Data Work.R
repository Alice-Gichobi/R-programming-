# data analytics with R
# loading the libraries
# create a vector containing the packages
# dplyr- helps us to inspect,select, filter and analyze data
# ggplot- helps us create professional data visualization
# skimr- provides a detailed summary of variables and distribution
packages<-c('dplyr','ggplot2','skimr')
# check which of the required packages are not installed
# requireNamespace()check whether a package is available without attaching it to the current r section
# sapply() applies a function of each element of a vector
missing_packages<-packages[
  !sapply(packages,requireNamespace,quietly=TRUE)
]
# install only the packages that are missing, this avoids reinstaling packages every time we run the scripts
# The purpose is to tell r to install packages only when at least one required package is  missing
if(length(missing_packages)>0){
  install.packages(missing_packages)
}
library(dplyr)
library(ggplot2)
library(skimr)
print("all required libraries are ready")
##############################################################################
# load the data
file_path<-file.choose()
# display the selected file path
print(file_path)
###################################################################
#read .csv()- reads the rows and columns from the csv file
#header=TRUE- tells r that the first row contain column names
#stringASFactors- keep text column as character data
#checknames=false- preserves the original column names
students<-read.csv(
  file=file_path,
  header=TRUE,
  stringsAsFactors=FALSE,
  check.names=FALSE
)
# display the first five rows to confirm 
head(students)
# view the dataset
View(students)
# display the firs 10 rows in the dataset
head(students,10)
# display the last 10 rows in the dataset
tail(students)
# check the sizee of the dataset
# dim() returns two numbers : rowfirst,columns second
dim(students)
# store the number of rows in an object
total_students<-nrow(students)
# store the number of columns in an object
total_variables<-ncol(students)
# \n- mean to start in a new line in the console output
# cat() - this will display the text and the value together
cat("number of records:",total_students,"\n")
cat("number of variables:",total_variables,"\n")
print("number of variables:",total_variables)
#inspect the column name
names(students)
# the colnames() funtion also returns the column names
#seq_along() generates a sequence from 1 to the number of columns
colnames(students)
data.frame(
  Column_Number=seq_along(names(students)),
  Column_Name=names(students)
)
# check the datatypes
# str() shows the number of observations, number of variables , column names
str(students)
class(students)
# display the datatype of every individual
# sapply () applies classto each column of the dataset
sapply(students,class)
# display the concise overview of the dataset
# glimpse()from dplry shows the columns names, types and sample
glimpse(students)
# generate the summary
# summary() gives a quick statistical summary of each column
summary(students)
# skim() provides a more detailed summary of every variable
# it includes the datatypes, missing values counts 
skim(students)
mean(students[['math score']])
median(students[['math score']])
sd(students[['math score']])
# check whether any writing score have missing value
sum(is.na(students[['math score']]))
sum(is.na(students[['writing score']]))
##############################################################################
#'DATA ANALYSIS WITH R
#load the libraries for R
#create a vector containing packages that we need
#dplyr helps us to inspect ,select,filter and analyse data
#ggplot help us create professional data visualization
#skmir provides a detailed summary of variables and distribution
packages<-c("dplyr","ggplot2","skimr")
#check with the require packages are not installed
#require Namespace() check wheather a package is available without attaching it to the current r section
missing_packages<-packages[
  !sapply(packages,requireNamespace,quietly=TRUE) 
]
#install only the packages that are miising thia prevent reinstalling packages every time we run the scrip
# the purpose is to tell R install packages only when missing
if (length(missing_packages)>0){
  install.packages(missing_packages)
}

#load dplyr
library(dplyr)
library(ggplot2)
library(skimr)
print("all required libraries are requred")
###################################################
#load the data
file_path<-file.choose()
#display the selected file path
print(file_path)
###########################################
#READ.CSV()READ THE ROWS AND COLUMNS FROM THE CSV FILE
#header=true tells r that the first rows contain column names
#stringsasfactor=false keeps text column as character data
#check.names=FALSE present the original column names
students<-read.csv(
  file=file_path,
  header=TRUE,
  stringsAsFactors=FALSE,
  check.names=FALSE
)
#disply the first few rows to confirm 
head(students)
#view the dataset
View(students)
#DISPLAY THe FIRST 10 ROWS
head(students,10)
#DISPA=LAY THe last 10 ROWS
tail(students,10)
#check the size of the datasst
#dim() returns two numbers rows first column second
dim(students)
#stores the no. of rows in an object
total_students<-nrow(students)
#stores the no. of column in an object
total_variables<-ncol(students)
#n\ means stsart a new line in the console output
#cat()display the text and value together
cat("number of records:",total_students,"\n")
cat("number of records:",total_variables,"\n")
print("number of records:",total_variables)
#inspect the columns name
names(students)
#column names function also returns the column names
colnames(students)
# seq_along ()generate a sequence from1 to the number of column 
data.frame(
  Column_Number=seq_along(students),
  Column_Name=names(students)
)
#check datatypes
str(students)
class(students)
#this shows the number of observation and variables
#column names, datatypes
#display the datatype os every individual
#sapply()applies class to each column of the dataset
sapply(students,class)
#display the concise overview of the dataset
#glimpse()from dplyr show the column names type and sample
glimpse(students)
#generate the summary
#summary()gives the quick statistical summary os each column
summary(students)
#skim() provides a more detailed summary of every variable
#it includes the datatype ,missing values count and distribution
skim(students)
mean(students[["math score"]])
median(students[["mathscore"]])
sd(students[["math score"]])
#check whether any writing score are missing
sum(is.na(students[["writing sore"]]))
sum(is.na(students[["math sore"]]))
###########################################################
#26 OCTOBER
#duplicated()to check whether a complete row has already appeared earlier
duplicated(students)
# sum()of counts how many duplicated rows were identified
sum(duplicated(students))
#count every unique values in each column
#sapply() applies a function to each column
#unique()identifies the distinct values in a column
#length()counts how many distinct values are there
sapply(students,function(column)length(unique(column)))
unique(students$gender)
unique(students$race)
unique(students$lunch)
# count the requency of categories
#table()counts the the number of accurrence of each category
table(students$gender)
table(students$lunch)
table(students$race)
table(students$'test preparation course')
#check the maimum and minimu score
#names()displat the exact column names
names(students)
#min() checks the lowest score
min(students$'math score')
min(students$lunch)
min(students$race)
#max()checks the highest score
max(students$'math score')
max(students$race)
max(students$lunch)
###########################################################
#DATA TYPES
#is.numeric()
is.numeric(students$gender)
is.numeric(students$'math score')
######create a simple data_summary
data_quality<-data.frame(
  check=c(
    "number of records",
    "number of columns",
    "total missing values",
    "exact duplicate rows"
  ),
  results=c(
    nrow(students),
    ncol(students),
    sum(is.na(students)),
    sum(duplicated(students))
  ))
#display the results
print(data_quality)
names(students)
#str()shows the data type of each column
str(students)
####################################
#select the three examination score
# we prepare two passible naming patterns 
#naming with spaces or naming with dots
if(all(c("math score","reading score","writing score")%in%names(students))){
  # if name contain spaces, select those columns
  score<-students[,c("math score","reading score","writing score")]
}else if(all(c("math score","reading score","writing score")%in%names(students))){
  score<-students[,c("math score","reading score","writing score")]
}else{
  stop("score columns not found.check names(students).")
}
#display the expected column
head(score)
################################
#mean()adds the scores and divide by the number
mean(score[[1]],na.rm=TRUE)#average mathematics score
mean(score[[2]],na.rm=TRUE)#mean of the reading score
mean(score[[3]],na.rm=TRUE)#average of writing score
#calculate the median score
median(score[[1]],na.rm=TRUE)#median mathematics score
median(score[[2]],na.rm=TRUE)#median of the reading score
median(score[[3]],na.rm=TRUE)#median of the writing score
#find the most frequent mathematics score
#table()count
math_frequency<-table(score[[1]])
#which marks help us identify the position of the larges frequency
#name()retrieve the score that at the position
math_mode<-names(math_frequency)[which.max(math_frequency)]
#display the most frequency  score
print(math_mode)
#display how many times did it appear 
max(math_frequency)
#range
# range = max - min
minimum_math <- min(score[[1]], na.rm=TRUE)
maximum_math <- max(score[[1]], na.rm=TRUE) # you had min() here, should be max()
math_range <- maximum_math - minimum_math

# display the results
minimum_math
maximum_math
math_range

# var() calculate the sample variance of mathematics score 
math_variance <- var(score[[1]], na.rm=TRUE)
# sd() calculate the sample standard deviations
math_sd <- sd(score[[1]], na.rm=TRUE)
math_variance
math_sd

# create descriptive statistical labels
# data.frame() combines our calc into a table
descriptive_stats <- data.frame(
  subject = c("mathematic score","reading score","writing score"),
  mean = sapply(score, mean, na.rm=TRUE),
  median = sapply(score, median, na.rm=TRUE),
  minimum = sapply(score, min, na.rm=TRUE),
  maximum = sapply(score, max, na.rm=TRUE),
  standard_deviation = sapply(score, sd, na.rm=TRUE)
)
descriptive_stats[,2:6] <- round(descriptive_stats[,2:6], 2)
print(descriptive_stats)
#################################################
# categorical data
# how many students are in each category
# tables() counts the number of students in each gender category
gender_counts<-table(students$gender)
# print the frequency table so that we can see the counts
print(gender_counts)
# sum () will add the category count
sum(gender_counts)
# calculate the gender percentage
# prop.table() convert frequency count into proportions
gender_percentages<-prop.table(gender_counts)*100
# round() display the percentage to 2 decimal
gender_percentages<-round(gender_percentages,2)
# print percentages for each category
print(gender_percentages)
race_counts<-table(students$race)
print(race_counts)
race_percentages<-prop.table(race_counts)*100
race_percentages<-round(race_percentages,2)
print(race_percentages)
######################################
#EDA AND DATA VISUALIZATION 
#EDA helps us investigate patterns,distribution,relationships and usual observation
#prepare the examination score
#n
names(students)
#
str(students)
#1st 6 rows
head(students)
####
##
hist(students$math score,  
     main = "Distribution of Mathematics Score", 
     xlab = "Mathematics Score",                 
     ylab = "Number of Students", 
     breaks=5,
     col = "steelblue",
     border="white"
)                          
#compare the three score distribution
#par(mfrow=c(1,3))  divides the plotting area into one row and 3 column
hist(students$writing score, 
     main = "Distribution of Writing Scores",   
     xlab = "Writing Score",                 
     ylab = "Number of Students",           
     breaks = 10,                            
     col = "skyblue",                        
     border = "yellow"                        
)

# reading score histogram
hist(students$reading score, 
     main = "Distribution of Reading Scores",   
     xlab = "Reading Score",                 
     ylab = "Number of Students",            
     breaks = 10,                            
     col = "pink",                        
     border = "skyblue"                        
)
##############################################################################
#create a box plot to compare score spread
# a box plot summarizes the distribution of numerical data
# it helps us to see the median, the middle row of the score
# the overal sread and potential outliers
#box() display the distribution of each score column
boxplot(
  students[, c("math score", "reading score", "writing score")],   # score columns only
  names = c("Mathematics", "Reading", "Writing"),                  # box labels
  main = "Comparison of Examination Scores",                       # title
  ylab = "Score",                                                  # y label
  col = c("blue", "pink", "purple")                                # box colours
)
sapply(students[, c("math score", "reading score", "writing score")], class)   # check types
#visualize the gender distribution
# a bar graph is suitable for categorical
#ylim start the vertical axis at 0 and leaves
gender_bars <- barplot(
  gender_counts,                                # counts per gender
  main = "Number of Students by Gender",        # title
  xlab = "Gender",                              # x label
  ylab = "Number of Students",                  # y label
  col = "green",                                # bar colour
  ylim = c(0, max(gender_counts) * 1.15)        # extra space above bars
)
#add the frequency count above each bars
text(
  x = gender_bars,                  
  y = gender_counts,               
  labels = gender_counts,           
  pos = 3     
)
#crete a sctter plot of mathematics and reading score
#a scatter plot helps to investigate the relationship btwn 2 variables
#plot()creates a scatter plot using 2 numeric variable
plot(
  students[["math score"]],                      # x: math score
  students[["reading score"]],                   # y: reading score
  main = "Mathematics and Reading Scores",       # title
  xlab = "Mathematics Score",                    # x label
  ylab = "Reading Score",                        # y label
  pch = 19,                                      # solid dots
  col = "brown"                                  # dot colour
)
#calculate the correlation btwn mathematics and reading
#cor()calculate the pearsonr correlation coefficient btwn two scores
#use"complete.obs test
math_reading_correlation<-cor(
  students[["math score"]],
  students[["reading score"]],
  use="complete.obs"
)
#round()display in decimal places
round(math_reading_correlation,3)
#compare all the three subjects using a correlation matrics
students_correlation<-cor(
  students,
  use="complete.obs"
)
round(students_correlation,3)
#######################################

