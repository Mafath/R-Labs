getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\R Lab 06")
getwd()


#Q01
data1<-read.table("Forest.txt", header=TRUE, sep = ",")
fix(data1)


attach(data1)


#Q02
#gives the summary/structure of the data set(Not asking for 5 number summary)
str(data1)


#Q03
#517 observations


#Q04
summary(wind)
min(wind)
max(wind)


#Q05
#5 number summary
summary(temp)


#Q06
boxplot(wind,
        horizontal = TRUE,
        outline = TRUE,
        pch=16
        )
boxplot.stats(wind)$out
#3 outliers


#Q07 - Negatively skewed distribution


#Q08
median(temp)


#Q09
mean(wind)
sd(wind)


#Q10
IQR(wind)


#Q11
#we have to draw the 2-way frequency table for the day and month
table(day,month)
#Answer = 21


#Q12
#avg(mean)
mean(temp[month == "sep"])


#Q13
count<-table(day[month == "jul"])
names(count[count==max(count)])





