getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\R Lab 04")
getwd()


#Import txt document
#header - is there any headers
data<-read.table("DATA 4.txt", header = TRUE)
data

#view editor mode
fix(data)


#Rename column name
names(data)<-c("Team", "Attendence", "Salary", "Years")
data

#accessing variables or columns directly without calling them
attach(data)



#Q2
#Generate boxplots
boxplot(Attendence, main = "Boxplot for Attendence", outline = TRUE, xlab = "Attendence")
boxplot(Attendence, main = "Boxplot for Attendence", outline = TRUE, xlab = "Attendence", horizontal = TRUE)

boxplot(Salary, main = "Boxplot for Salary", outline = TRUE, xlab = "Salary")
boxplot(Salary, main = "Boxplot for Salary", outline = TRUE, xlab = "Salary", horizontal = TRUE)

boxplot(Years, main = "Boxplot for Years", outline = TRUE, xlab = "Years")
boxplot(Years, main = "Boxplot for Years", outline = TRUE, xlab = "Years", horizontal = TRUE)


#Generate histograms
hist(Attendence, main = "Histogram for Attendence", ylab = "Frequency", col = "skyblue")
abline(h=0)

hist(Salary, main = "Histogram for Salary", ylab = "Frequency")
abline(h=0)

hist(Years, main = "Histogram for Years", ylab = "Frequency")
abline(h=0)

#Generate stem-Leaf plot
stem(Attendence)
stem(Salary)
stem(Years)


#mean values
mean(Attendence)
mean(Salary)
mean(Years)


#median values
median(Attendence)
median(Salary)
median(Years)


#Standard Deviation values
sd(Attendence)
sd(Salary)
sd(Years)


#summary of all Q values
summary(Attendence)

#Quantile Value
#First quartile
quantile(Attendence)
quantile(Attendence)[2]  #Q1 Index

#Third quartile
quantile(Attendence)
quantile(Attendence)[4]  #Q3 Index


#Salary columns
quantile(Salary)
quantile(Salary)[2]  #Q1 Index

quantile(Salary)
quantile(Salary)[4]  #Q3 Index


#Years columns
quantile(Years)
quantile(Years)[2]  #Q1 Index

quantile(Years)
quantile(Years)[4]  #Q3 Index


IQR(Attendence)
IQR(Salary)
IQR(Years)


#Q3
#Mode = most frequent value
#Function inorder to calculate the mode value
get.mode<-function(Y){
  
  counts<-table(Y)                   #Creates a frequency table of all unique values in Y.
  names(counts)[counts==max(counts)] #Finds the column name (value) of the element(s) with the highest count
  
}

#calling function
get.mode(Years)

table(Years)

#Q4
get.outliers<-function(z){
  q1<-quantile(z)[2]
  q3<-quantile(z)[4]
  
  #calculate IQR value
  iqr<-q3-q1
  
  ub<-q3+1.5*iqr
  lb<-q1-1.5*iqr
  
  print(paste("Upper bound value", ub))
  print(paste("Lower bound value", lb))
  
  print(paste("Outliers", paste(sort(z[z<lb | z>ub]),collapse=",")))
  
}

get.outliers(Years)



boxplot.stats(Years)$out


