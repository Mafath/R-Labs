#Q01
#1.1
?Binomial

#1.2 - p(x=40)
dbinom(40,44,0.92)

#1.3 - p(x<=35)
pbinom(35,44,0.92) #upper limit ek danna(35)

#1.4 - p(x>=38)
1-pbinom(37,44,0.92)
pbinom(37,44,0.92,lower.tail = FALSE)

#1.5 - p(40<=x<=42)
pbinom(42,44,0.92) - pbinom(39,44,0.92)


#When you use pbinom() in R, you’re asking for the cumulative probability — that means adding up all probabilities from one side of the distribution.

#There are two “sides” (called tails) of a probability distribution:

#Lower tail	All outcomes up to a certain value
#Upper tail	All outcomes above a certain value

#In R pbinom() gives you the lower limit by default. If you wanna get upper limit 'lower.tail = FALSE'




#Q02
?Poisson
#2.1 - p(x=6)
dpois(6,4.5)
#2.2 - p(x>6)
ppois(6,4.5, lower.tail = FALSE)



#Q03
?Exponential
#3.1
pexp(3, rate = 0.5)
#3.2
pexp(4, rate = 1/2, lower.tail = FALSE)
#3.3
pexp(4, rate = 1/2) - pexp(2, rate = 1/2)



#Q04
?Normal
#4.1
1 - pnorm(37.9,36.8,0.4)
#4.2
pnorm(36.9,36.8,0.4) - pnorm(36.4,36.8,0.4)
#4.3
qnorm(0.012,36.8,0.4)
#4.4
qnorm(0.01,36.8,0.4, lower.tail = FALSE)



?Normal

pnorm(37.9,36.8,0.4,lower.tail = FALSE)

pnorm(36.9,36.8,0.4) - pnorm(36.4,36.8,0.4)


qnorm(0.012,36.8,0.4)

qnorm(0.01,36.8,0.4, lower.tail = FALSE)




