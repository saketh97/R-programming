#basic functions
add_numbers <- function(x,y) {
  x+y
}
add_numbers(6,7)

#default parameters

hello <- function(x, y="Hello there"){
  paste(y,x, sep=" ")
}
hello("saketh")

#Flexible arguments the "..." 3 dots allow the flexibility

string <- function(...,x=" "){
  paste(..., sep=x)
}

string("a","b","c")
string("a","b","c",x="_")

#data processing

find_max_value <- function(x){
  max_value <- max(x, na.rm=TRUE)
  paste("The hgihest value is",max_value, sep=" ")
}

find_max_value(chickwts$weight)

# conditional logic in functions
check <- function(value){
  ifelse(value>200, "High","low")
}
check(chickwts$weight)


# return inside function

c_to_f <- function(celsius, freezing=32){
  multiplication <- 9/5 * celsius
  f<- multiplication+freezing
  
  return(f)
}

c_to_f(20)
################################################################################
# R has 3 class systems 
# S3 -> has no formal, predefined definition
# basically a list with its class attribute set to some class name
# the components become member variables of the object

#S3 - Generic function, informal - Most base R and CRAN packages, quick work

new_account <- function(owner, balance=0){
  stopifnot(is.character(owner),is.numeric(balance))
  structure(list(owner=owner, balance=balance),class='account')
}


# generic 
deposit <- function(x,amount,...) UseMethod("deposit")

#method
deposit.account <- function(x,amount,...){
  x$balance = x$balance + amount
  x
}

# method for existing generic
print.account <- function(x,...){
  cat("Account<",x$owner,">:",x$balance,"\n", sep=" ")
  invisible(x)
}

a<-new_account("saketh",50)
a<-deposit(a,50)
a


# inheritance uses a class vector and NextMethod() calls parent method
new_savings <- function(owner, balance=0, rate=0.04){
  obj<- new_account(owner, balance)
  obj$rate=rate
  class(obj)<- c("savings",class(obj))
  obj
}

print.savings<- function(x,...){
  NextMethod()
  cat("Rate:", x$rate,"\n")
  invisible(x)
}  

s<- new_savings("saketh",500)
s

inherits(s,"account")
################################################################################
#s4 gives formal class definitions, typed slots, validity checks and mutable dispatch

setClass("Account", 
         representation(owner="character", balance="numeric"),
         prototype(balance=0),
         validity = function(object){
          if(object@balance < 0) "balance cannot be negative" else TRUE 
         })

a<- new("Account", owner="saketh",balance=100)

a@balance

#generic and the method
setGeneric("deposit",function(obj,amount) standardGeneric("deposit"))

setMethod("deposit","Account", function(obj,amount){
  obj@balance <- obj@balance + amount
  validObject(obj)
  obj
})

#override show
setMethod("show","Account", function(object){
  cat("Account<",object@owner, ">:", object@balance, "\n",sep=" ")
})


#Inheritence
setClass("Savings",contains ="Account", representation(rate="numeric"))
setMethod("deposit","Savings",function(obj,amount){
  obj<-callNextMethod()
  obj
})

#multiple dispatch
setGeneric("combine",function(x,y) standardGeneric("combine"))
setMethod("combine",signature("Account","Account"), function(x,y){
  new("Account",owner=x@owner, balance=x@balance + y@balance)
})

################################################################################
# Reference class - R5
# objects are mutable, with methods live inside class
