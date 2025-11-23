getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\Lab 02 docs")
getwd()


#01 - If-else condition
x<-4

x


if(x>0) {
  print("Positive Number")
}else{
  print("Negative Number")
}


#02 - nested If-else condition


Y<-0
if(Y>0){
  print("Positive Number")
}else if(Y<0){
  print("Negative Number")
}else{
  print("Zero")
}


#03 - while loop........(output should be 1,2,3,4,5,6)
i<-1

while(i<=6){
  print(i)
  i=i+1
}


#04 - for loop........(output should be 7,8,9)

for(i in 7:9){
  print(i)
}




#05 - Importing & Exporting



#import data from csv file(Excel file)
data1<-read.csv("DATA 2.csv")
#if wanna see in editor mode
fix("data1")
#if wanna see in console
data1


#import data from txt file
data2<-read.table("Data1.txt")
#if wanna see in editor mode
fix("data2")
#if wanna see in console
data2





#write data into a csv file
write.csv()

#write data into a txt file
write.table()

#--------------------------------------------------------------------------------------------------------
test <- c(1,2,3,7)  #here we creates a vector which contains these numbers and, assigns it to the variable called "test"

#Print all in test
for (i in test) {
  print(i)
}

#Print all in test-another method
for (i in 1:length(test)) {
  print(test[i])
}

#Print a specific value
print(index[4])
#--------------------------------------------------------------------------------------------------------


index<-c(1,2,3)
Name<-c("Kamal","Nimal","Sunil")
Marks<-c(23,56,40)

datFrame<-data.frame(index,Name,Marks)  #Build a data frame
datFrame   #see in console
fix(datFrame)   #see in editor mode

#write.csv() and write.table() must be given a data frame to store
write.csv(datFrame, "dataframe.csv")    # Save as CSV
write.table(datFrame, "dataframe2.txt")   # Save as text file



#Functions
function_01<-function(a,b){
  y<-a+b
  #print(y)
  cat("Addition of", a, "+", b, "\n=", y)
}
  
#calling my function
function_01(4,6)






#Q1

quadroots<-function(a,b,c){
  x1=(-b+sqrt(b^2-4*a*c))/(2*a)
  x2=(-b-sqrt(b^2-4*a*c))/(2*a)
  
  print(x1)
  print(x2)
}


quadroots(2,3,1)

#Q02

m<-c(1,2,3)
m[1]/m[2]^3-1+2*m[3]-m[2-1]



#Q4
vec1<-c(1:20)
sum(vec1%%3==0)  #sum() adds the TRUE values


#Q04  my answer
myFunc<-function(k){
  count<-0
  test2<-c(1:k)
  
  for(i in 1:k){
    if(i%%3 == 0){
      count<-count+1
    }
  }
  print(count)
}

myFunc(20)


#Q05

A<-c(1,2,3,4,5,6,7,8,9)
B<-c(2,5,9,12,34)

for(i in A){
  for(j in B){
    if (j == i){
      print (i)
    }
  }
}


#Q6
#vector is same as the array
data3<-c(100,67,45,235)
max<-0
maxIndex<-0

for(i in 1:length(data3)){
  if(max<data3[i]){
    max<-data3[i]
    maxIndex<-i
  }
}

maxIndex

#Q7
which.max(data3)

#Q8
#Findout - A value =?
#P-original money lent = 5000
#R = interest = 11.5
#n = 15


A<-0

moneyOwed<-function(P,R,n){
  for(i in 1:n){
    A = P*((1+(R/100)))^i
    cat("Interest for" , i , "years" , "=" , A , "\n")
  }
}

moneyOwed(5000, 11.5, 15)


