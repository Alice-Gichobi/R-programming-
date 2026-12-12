#my first R class
#ARITHMETIC OPERATIION
45+50 #addition
499-66 #subtraction
100/4 #division
#variables
#variables should not start with a digit 
student_marks<-70
student_marks<-70 
#r is case sensitive
#variable name should start with a letter or a dot
.student<- 'Alice'
student_marks<-70
# variable name should contain letters, numbers and underscore 
# a variable is a container that holds a value
#<- means assign a value on the right to the project on the
age<-21
age
print (age)
y=45
y
score<-68
name<- 'Sylvia'
age+10
score+10
#goodnames
student_name<- 'Faith'
total_marks<-400
average_score<-68.9
monthly_salary<-50000
total_marks
monthly_salary
student_name
#R DATA TYPES
#Numeric 
#numeric data are commonly used for measurements and quantities such as age, income, height
height<-1.75
temperature<-27.8
salary<-40000
class(age)
typeof(age)
class(salary)
typeof(salary)
class(height)
typeof(height)
amount<-60L
class(amount)
typeof(amount)
#An integer value should have the 'L' after the value
#Double is a way to store the numerical value in R only not Python
#CHARACTER
#character data represents text
#text is placed in quotation marks "",''
name<-'Alice'
class(name)
typeof(name)
course<-"Data Science"
class(course)
typeof(course)
county<-"Kirinyaga"
class(county)
typeof(county)
#LOGICAL DATA
#logical values can only be TRUE or FALSE
is_student<-TRUE
has_passed<-FALSE
class(is_student)
typeof(is_student)
class(has_passed)
typeof(has_passed)
#COMPARISON 
#is 90 greater than 40
#is 40 equals 30
90>40
40==30
#test 4000 is less than 3500
#test whether 80 is equals to 90
4000<3500
80==90
80==80
 #assign two variable to a value and perform the following arithmetic operations (subtraction, addition, division,multiplication)
a<-80 
b<-4
a
a*b #multiplication
a+b #addition
a-b #subtraction
a/b #division
#LOGICAL OPERATOR
Age<-25
Score<-80
#AND: both conditions must be TRUE
Age>20&Score>70
#OR: atleast one condition must be TRUE
Age>30&Score>90
#FACTORS
#a factor is used to present categorical data #c: combinesall the gender
gender<-factor(c('male','female','Male','Female'))
#display the factor
gender
#display the categories 
levels(gender)
#check class
class(gender)
typeof(gender)
#create a factor and display the factor level and class
tribe<-factor(c('Kikuyu','Kalenjin','Luhya','Kamba','Swahili'))
tribe
levels(tribe)
class(tribe)

#DATA STRUCTURES IN R
#VECTORS
#vectors holds all multiple values 
#c():"combineor concatinate" it is used to put multiple values together into a vector
marks<-c(48,45,67,80,78)
marks
score<-c(29,33,67,93,NA,55,67,78)
typeof(score)
#check which value are missing
is.na(score)
student_marks<-c(80,67,56,89,70,74)
student_marks
#calsulate mean
mean(student_marks)
#the highest marks
max(student_marks)
#find the lowest marks
min(student_marks)
#calculate the totals
sum(student_marks)
#count the numbers of the values in r
length(student_marks)
#add marks
student_marks+5
#create a vector that adds scores in what 10 value in each and calculate the min, max,sum, length, 
#multiply each score by 2 in the end
scores<-c(39,50,56,87,45,32,76,95,44,68)
scores
min(scores)
max(scores)
sum(scores)
length(scores)
scores*2
median(scores)
#INDEXING 
#get the first values 
student_marks[1]
#get the second 
student_marks[2]
student_marks[4]
#get values from the first to the third
student_marks[c(1:3)]
#get values from position 2 to 4
student_marks[2:4]
student_marks
#########################################
#MATRIX
marks<-matrix(
  c(70,60,50,40,30,20),
  nrow=3
)
marks
#create a matrix with 4 rows 
Age<-matrix(
  c(23,45,19,56,34,25,26,40),
  nrow=4
)
Age
#create a matrix with 3 rows, 4 columns and determine each dimensions 
monthly_salary<-matrix(1:12,nrow=3,ncol=4)
monthly_salary
#access the dimension of the matrix
nrow(monthly_salary)
ncol(monthly_salary)

#create a matrix called score
score<-matrix(
  c(20,44,53,47,68,22),
  nrow=2
)
score
#extract row1,col1
score[1,1]
score[2,1]
#create a matrix with 3 rows and 5 col detemine the dimension of the matrix and extract row 2 col2
stacks<-matrix(1:15,nrow=3,ncol=5)
stacks
stacks[2,2]
nrow(stacks)
ncol(stacks)
#################################################################################
#LIST
#A list can store different types of information 
student<-list(
  name="Mary",
  age=22,
  score=68,
  passed<-TRUE
)
student
#access the student name
student$name
student$age
student$score
#create a list that stores students age, course, county, name and display the students age and course
student
#######################################################################################

#FACTORS
#Factor used to represent categorical data
gender<-factor(
  c("male","female","Male","Female")
)
gender
class(gender)
levels(gender)
typeof(gender)

#create a factor for a course
course<-factor(
  c("IT","data science","software","developpment")
)
course
levels(course)
class(course)
##############################################################################################

#FUNCTIONS
#Function helps us to reuse code
square_number<-function(x){
  x*x
}
#use our function
square_number(76)
#create a function that is able to calculate the sum of two numbers 
sumation<-function(y,x){
  y+x
}
sumation(170,40)
####################################
#create a function that calculates average of three numbers
avg_number<-function(x,y,z){
  (x+y+z)/3
}
avg_number(10,15,30)
#create a function that accepts a vector of numbers and calculate the average
##############################################################################################

######### CONDITIONAL STATEMENT
#IF STATEMENT
marks<-80
if(marks<=60){
  print("pass")
}
score<-90
if(score>=80){
  print('excellent')
}
### IF ELSE
marks<-46
if(marks>=50){
  print("Pass")
}else{
  print("Fial")
}
age<-18
if(age>=18){
  print("You can vote")
}else{
  print("You're too young to vote")
}

###### MULTIPLE CONDITIONS
#ELSE IF
marks<-78
if(marks>=70){
  print("distinction")
}else if(marks>=60){
  print("Credit")
}else if(marks>=50){
  print("pass")
}else{
  print("fail")
}
# marks above 70 print grae A above 60 = B, 50=C, 40=D, below 40=fail
score<-55
if(score>=70){
  print("Grade A")
}else if(score>=60){
  print("Grade B")
}else if(score>=50){
  print("Grade C")
}else if(score>=40){
  print("Grade D")
}else{
  print("Fail")
}
####### LOOP
marks<-c(45,67,78,56,80)
for(mark in marks){
  if(mark>=50){
    print("Pass")
  }else{
      print('Fail')
    }
  }
scores<-c(46,67,89,34,56,78)
for(score in scores){
  if(score>=80){
    print("excellent")
  }else if(score>=70){
    print("good")
  }else if(score>=60){
    print("fair")
  }else if(score>=50){
    print("better")
  }else{
    print("Fail")
  }
}
#### loop a vector and check whether the number is even or odd
numbers<-c(20,34,33,29,22,15)
if(number%%2==0){
    print("even")
  }else{
    print("odd")
  }

#A student score 78 marks.write an R program that display (pass if only marks>=50)
marks<-68
#write if student passed
if(marks>=50){
  print("pass")
}
#A student must be atleast 18 old to register a perticular program
#write an R program that display "Eligible" if the student is above 18
student<-19
#check eligibility
if(age>=18){
  print("Eligible")
}
# a student score 43 marks. 
#write an R program that diplays pass if the marks is above 50 and the program should display fail otherwise
mark<-40
if(mark>=50){
  print("Pass")
}else{
  print("Fail")
}
# write an R program that detemines whether a number is odd or even
number<-23
if(number%%2==0){
  print("even")
}else{
  print("odd")
}

# Create a program that classifies temperature as 
#30 or above= hot
#20 -29 =warm
#10-19 = cool
#below 10= cold
temperature<-23
if(temperature>=30){
  condition<-"hot"
}else if(temperature>=20){
  condition<-"warm"
}else if(temperature>=10){
  codition<-"cool"
}else{
  condition<-"cold"
}
print(condition)
# classify an employee according to salary
#100000 or above = senior level salary
#60000- 99000= middle salary level
#30000-59000= junior salary level
#below 30000= entry salary level
salary<-89000
if(salary>=100000){
  print("Senior level salary")
}else if(salary>=60000){
  print("Middle salary level")
}else if(salary>=30000){
  print("Junior salaried level")
}else{
  print("Entry salary level")
}

#A college wants to determine whether a student can be admitted
#the student should satisfy both conditions
#kcse = 60
#age = 18 (atleast)
#if both conditions are satisfied, display (admitted)otherwise display (not admitted)
kcse<-73
age<-12
if(score>=60&&age>=18){
  print("admitted")
}else{
  print("Not admitted")
}
# a student qualifies for a scollarship if
#1. marks atleast 80
#2. attendance is atleast 75%
#write an R programme to determine whether the student qualifies
marks<-79
attendance<-80
if(marks>=80&&attendance>=75){
  print("qualified")
}else{
  print("Not qualified")
}
# write a for loop that prints numbers from 1-10
for(c in 1:10){
  print(c)
}
#write a for loop that displays students marks
marks<-c(69,45,67,92,62)
#loop through every mark
for(mark in marks){
  print(mark)
}
#use a for loop and if ... else statement to print pass or fail for every student
marks<-c(69,45,67,92,62)
#create a loop for marks
for(mark in marks){
  if(mark>=50){
    print("pass")
  }else{
    print("fail")
  }
}
# use for loop to calculate and evaluate the square of every number from 1-5
for(number in 1:5){
  #calculate the square
  square<-number^2
  print(square)
}
#write a vector for sale and write a for loop that calculates the total sales
for(sales in 23000:90222){
  addition<-sales
}