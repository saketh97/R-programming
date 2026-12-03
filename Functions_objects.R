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
