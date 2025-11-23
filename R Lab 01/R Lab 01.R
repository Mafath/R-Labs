?solve #get help in the R 
help(setwd)
help("data.frame")
installed.packages("ggplot2") #install the package not list in the system library







print("Hello1")
message("Hello1")
cat("Hello world")  #use to concat
print(100:150)

getwd() #to get the current working directory in R
setwd("C:\\Users\\ahame\\Desktop\\R Lab") #to change the currunt working directory in R
getwd()



#---------------------------------------------------------------------operations-------------------------------------------------------------------
print(2+8)
2+8       #print keyword is not mandatory for mathematical operations
900-70
10*5
600/2
10/3
600%/%2  #integer division
10%/%3

4^4      #exponentiation
4**4     #exponentiation

600%%2   #modulus
10%%3


#-------------------------------------------------------------------creating new variables-------------------------------------------------------------------
x=5      #assignment operator
x=20     #x is re assigned
x<-80    #leftward assignment
x<- -90  #Now x is updated to -90.
-90->x   #rightward
x<<-100  #super-assignment operator.only used in function,to access variables in the global environment

x=5
y=-4
isTRUE(x<y)
print(x<y)
isTRUE(x<=y)
isTRUE(x>y)
isTRUE(x>=y)
isTRUE(x==y)
isTRUE(x!=y)
isTRUE(x<6|y>0)
isTRUE(x<6&y<0)

a <- TRUE
b <- FALSE
print(a&b)
print(a|b)
print(!a)

marks = 75
pass = marks>50
print(pass)

#============================================================Fundamental Data Object============================================================


#-------------------------------------------------------------------Vectors-------------------------------------------------------------------


#vectors - to use numeric/character/complex/logical
age<-c(1,2,3,4,5)   #In R, c() stands for combine or concatenate.It is used to create vectors, which are one-dimensional arrays that hold elements of the same data type.
age

num<-c(1L,2L,7L)
name<-c("Uth","Sandu","Jay")
letter<-c("A","B","C")
logic<-c(TRUE,FALSE,TRUE)



class(age)
class(num)
class(name)
class(letter)
class(logic)


# to check the type of a vector
class(age)
typeof(age)
mode(age)
is.numeric(age)

  

#-------------------------------------------------------------------factors-------------------------------------------------------------------


#factors - factor is a character vector.it uses to store categorical data efficiently
# Syntax: factor(x, levels, labels)
# x → the input vector.
# levels → the possible unique values (categories).
# labels → the human-readable names for those categories.

gender<-c(1,0,1,1)
gender
class(Gender)  #numeric

Gender<-factor(gender, c(0,1), c("female","male")) #0 as female,1 male
Gender
class(Gender) #factor



#-------------------------------------------------------------------Lists-------------------------------------------------------------------

p<-c(1, 5, -6)        # numeric vector
q<-c("p", "a", "v")   # character vector
r<-c(TRUE, FALSE)     # logical vector
s<-c("green")         # character vector (length 1)

myList <- list(p,q,r,s)  # combine into a list. list() can hold different types of objects (numeric, character, logical, even other lists or data frames).
myList
class(myList) #list

myList[2]


#-------------------------------------------------------------------Matrix-------------------------------------------------------------------

assa<-c(1,2,3,12)
matrix9 <- matrix(assa, nrow=2, ncol=2, byrow=TRUE) #byrow=TRUE → fill row-wise
matrix9
View(matrix9)
class(matrix9) #class-"matrix" "array"

matrix2 <- matrix(c(1,2,3,4), nrow=2, ncol=2, byrow=FALSE) #byrow=FALSE → fill column-wise (default).
matrix2
View(matrix2)

matrix3=matrix1+matrix2
matrix3
View(matrix3)

matrix4=matrix1-matrix2
matrix4
View(matrix4)

matrix5=matrix1*matrix2
matrix5
View(matrix5)

#-------------------------------------------------------------------data frame-------------------------------------------------------------------
height <- c(165, 170.5, 149.6)
weight <- c(55.7, 68, 49.5)
table1 <- data.frame(height,weight)

#data.frame() combines multiple vectors into a table-like structure.
#Each vector becomes a column.
#Columns can be different types (numeric, character, logical, factor, etc.).
#All columns must have the same length.


table1
table1$height #Use $ to access columns
class(table1) #data.frame


#-------------------------------------------------------------------Sachithra-------------------------------------------------------------------
log(10)
log(100, base=10)
log10(1000)
log2(8)

sqrt(64)
sqrt(-9)     #output - NaN(Not a Number)   real number range eke mekata value ekak naa



