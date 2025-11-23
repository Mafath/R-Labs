getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\R Lab 08")
getwd()

data1<- read.table("Data - Lab 8.txt", header = TRUE)
fix(data1)

#change data structure
Nicotine
nicotine<-nicotine[[1]]

attach(data1)
Nicotine

#Q01
mean(Nicotine)
var(Nicotine)
sd(Nicotine)


#Q02
s <- sample(Nicotine,5)  # sample with 5 cigarettes
s

samples<-c()
n<-c()

for(i in 1:30){
  s<-sample(Nicotine,5)
  samples<-cbind(samples,s)
  n<-c(n,paste0('S',i))
}


colnames(samples) <- n    #colnames - column names   #Samples eka matrix ekak ho dataframe ekak nan colnames() use karanna puluwan.
samples                                             #vectors walata colnams() use karanna ba


S_means <- colMeans(samples)  #colMeans - columns Means #Samples eka matrix ekak ho dataframe ekak nan colMeans() use karanna puluwan.                                                      #vectors walata colMeans() use karanna ba
S_means

s_variance <- apply(samples, 2,var)     
s_variance
#apply(X, MARGIN, FUN) - X → matrix / data frame
#MARGIN → 1 = rows, 2 = columns
#FUN → function (mean, sum, var, sd, etc.)

#samples → matrix (5 rows × 30 columns)

#Q03---------------------
mean(S_means)
var(S_means)

#Q04----------------------
mean(Nicotine)
mean(S_means)
#Answer - 2 values are approximatly equal

#Q04----------------------
var(Nicotine)
var(S_means)
#Answer - 2 values are not equal. Variance of sample means is smaller than population variance.



















getwd()
setwd("C:\\Users\\ahame\\Desktop\\R Lab\\R Lab 08")
getwd()

data1<- read.table("Data - Lab 8.txt", header = TRUE)
fix(data1)

attach(data1)

Nicotine

samples<-c()
n<-c()

for(i in 1:30){
  s<-sample(Nicotine, 5)
  samples<-cbind(samples,s)
  n<-c(n,paste0("s",i))
}

sample_means<-colMeans(samples)
sample_variance<-apply(samples,2,var)


samples<-c()


for (i in 1:30){
  s<-sample(Nicotine,5)
  samples<-cbind(samples,s)
  n
}


sum(Gender == "Female" & Card == "Platinum")


