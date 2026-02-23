print(paste("hello world"))
a<-"hello"
a
a=10
print(a)
plot(100,200)
barplot(10,20)
20->b
b
#vector
a=c(20,4,5)
a
a=c(20,4.4,5)
a
#list
l=list(3,4,5,6,6.5)
l
#dataframe
a=c(3,45,6,6)
b=c("dfdf","rrfrsf","efr","tyf")
d=c(3,4,5,6)
df=data.frame(a,b,d)
print(df)
tel=c(23,45,56)
eng=c(24,45,50)
sci=c(23,55,6)
soc=c(23,65,56)
df=data.frame(tel,eng,sci,soc)
print(df)
#array
a=array(c(23,4,55,6,6),dim=c(2,3,1))
a
#matrix
b=matrix(c(23,45,67,87),nrow = 2,ncol = 3,byrow = TRUE)
b
#operators
a=10
b=40
a+b
a=c(10,20,30)
b=c(10,20,40)
a+b
a=10
b=40
a%%b
a=10
b=40
a%/%b
#relational operators(<,>,<=,>=,==,!=)
a=10
b=30
a<b
#logical operrators
#&,|,!,&&,||
a=c(10,20,30,TRUE)
b=c(10,20,40,FALSE)
a&b
#assignment opetayors
#=,->,<-
#miscellaneous operators
#%in%
#%*%
a=1:20
b=23
print(b%in%a)
a=c(10,20,30)
b=c(30,30,40)
a%*%b
#input values
a=readline(prompt="netre the value of a: ")
a=as.integer(a)
class(a)
#scan
d=scan()
print(d)
#cat(concatinate)
a=readline("enter the value:")
cat("a:",a)