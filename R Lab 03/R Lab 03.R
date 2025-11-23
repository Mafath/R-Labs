getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\Lab 03 docs")
getwd()



# data1 is the variable name you chose.
# The object stored in that variable is a data-frame
# Each column of that table is itself a vector.
# So data1 isn’t a simple vector; it’s a data-frame variable that holds multiple vectors arranged as columns.

data1 <- read.csv("DATA 3.csv")
fix(data1)

#rename column names
print(names(data1))  #prints the current column names
names(data1) <- c("Age", "Gender", "Accommodation")
print(names(data1))
data1
fix(data1)

#rename gender categorical data set
data1$Gender <- factor(data1$Gender,c(1,2), c("Male", "Female"))  #selects the column named "Gender" from the data-frame data1. The $ operator pulls out that single vector.
data1

# factor() turns that numeric vector into a categorical variable.
# c(1,2) tells R the existing codes in the data are 1 and 2 and fixes their order of levels.
# c("Male", "Female") supplies the labels that will replace those codes.


#rename accommodation categorical data set
data1$Accommodation <- factor(data1$Accommodation,c(1,2,3), c("Stays at Home", "Boarded Students", "Lodging"))
data1

#Save the changes to the csv file
attach(data1)


#Q02
#Gender frequency table
Gender.freq<- table(Gender)
Gender.freq


#Accommodation frequency table
Accommodation.freq<- table(Accommodation)
Accommodation.freq


#Create pie charts
pie(Gender.freq, main="pie chart for gender")
pie(Accommodation.freq, main="pie chart for accommodation")


#create bar charts
barplot(Gender.freq,main ="bar chart for gender", ylab="frequnecy")
abline(h=0)
barplot(Accommodation.freq,main ="bar chart for accommodation", ylab="frequnecy")
abline(h=0)


#create box plots
boxplot(Age, main = "box plot for age")




#Q03
#two way frequenct table
gen_acc.freq<- table(Gender, Accommodation)
gen_acc.freq

#stach bar chart
barplot(gen_acc.freq, main="Gender & Accommodation", legend=row.names(gen_acc.freq))
abline(h=0)


#cluster bar chart
barplot(gen_acc.freq,beside = TRUE, main="Gender & Accommodation", legend=row.names(gen_acc.freq))



#Q04, side by side boxplot
boxplot(Age~Gender, main="box plot for age by gender",ylab="Age")
boxplot(Age~Accommodation, main="box plot for age by gender",ylab="Accommodation")

#Change the shape of outlier
boxplot(Age~Accommodation, main="box plot for age by gender",ylab="Accommodation", outpch= 99)


#Q05
xtabs(Age~Gender+Accommodation)/gen_acc.freq

