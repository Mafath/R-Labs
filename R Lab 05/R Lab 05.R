getwd()
setwd("C:\\Users\\it23711914\\Desktop\\R Lab 5")
getwd()

data<-read.table("Data.txt", header= TRUE, sep=",")
data<-read.table("Data.txt", header = TRUE)
data<-read.table("Data.txt")

data
fix(data)

names(data) <- c("x1","x2")
fix(data)

#run 2 times
attach(data)


#q1
hist(x2, main="Histogram for no of share holders")

#q2
#n = no of classes
#length = n + 1
hist(x2, main="Histogram for no of share holders", breaks = seq(130,270,length = 8), right = FALSE)

#q3
#step1
histogram<-hist(x2, main="Histogram for no of share holders", breaks = seq(130,270,length = 8), right = FALSE)
breaks <- round(histogram$breaks)
breaks

#step2
freq<-histogram$counts
freq

#step3
mids<-histogram$mids
mids

#empty vector
classes <-c()

for(i in 1:length(breaks) - 1){
  classes[i]<-paste("{",breaks[i],",",breaks[i+1],"}")
}

cbind(class=classes, frequency=freq)


#q4
lines(mids,freq)
plot(mids,freq, type="l", main = "freq ploygon for no of shareholders", ylab = "frequency", xlab = "shareholders", ylim = c(0,max(freq)))


#q5
cum.freq <- cumsum(freq)
cum.freq

#empty vector
new<-c()

for(i in 1:length(breaks)){
  if(i==1){
    new[i]=0
  }else{
    new[i]=cum.freq[i-1]
  }
}


plot(breaks,new,type = "o", main = "frequency polygon for no of shsareholders", 
     ylab = "cummulative frequency", xlab = "shareholder", ylim = c(0,max(cum.freq)))

cbind(upper=breaks,cumfreq=new) #cum freq


#q6

sum(freq) * 0.75

abline(h=sum(freq) * 0.75, v = 216)







