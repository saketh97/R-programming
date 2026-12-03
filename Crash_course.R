# ctrl + Enter to run a line

# How to get help with commands - use '?'
?mean
?ChickWeight

# objects and functions
5+6

x<- 5
b<- 6

x+b

sum(x,b)

# concatenation 'c' like a list
ages<-c(5,6)
ages
sum(ages)

names <- c('john','james')
names

#creating a data frame 
friends <- data.frame(names,ages)
View(friends)
str(friends)  # displays the structure of data frame

friends$ages # $ to look at a particular variable

sum(friends$ages)

#sub setting data frame
friends[1,1]  # a particular row and column
friends[,1]  # for getting column 1 which is names
friends[1,]  # for getting row 1

data() # list of all the datasets available in R
View(BOD) # view a particular dataset

#install.packages("tidyverse")
library(tidyverse) # load the package

View(starwars)

# the pipe operator ' |> ' or '%>%' it is like saying "and then" so it runs
# all the 49 to 54 together. Like a complex SQL command but in the given order.
starwars |> 
  filter(height> 150 & mass < 200) |> 
  mutate(height_in_meters = height/100) |>  # mutate is change, either to create new or modify existing variable
  select(height_in_meters, mass) |> 
  arrange(mass) |> # arrange=order by smallest to biggest. add "-" to "mass" then biggest to smallest 
  View() 
  #plot()  # view will show data and plot will display. cant do both together.


####################################Explore#####################################
View(msleep) #view the dataset
glimpse(msleep)  # quick overview of data
head(msleep) # top 6 rows
class(msleep$name) # what is the type of the variable.
length(msleep)  # no of variables in dataset
length(msleep$name) # no of rows in that variable
names(msleep) # gives all the column names in dataset
unique(msleep$vore) # unique values in that variable
complete.cases(msleep) # gives rows of data with no missing

missing <-!complete.cases(msleep)
msleep[missing,]  # get all the rows where there is atleast 1 value missing


#####################################clean######################################
starwars |> select(name, height, mass)

starwars |> select(1:3)  # select by columns

starwars |> select(ends_with("color")) |>  View() # select data of columns whose column name endswith color

starwars |> rename('characters' = 'name') |>  head() # rename the "name" variable into "characters"

starwars$hair_color <- as.factor(starwars$hair_color) # change the column type to factor
class(starwars$hair_color)

starwars |> mutate(hair_color = as.character(hair_color)) |> glimpse() # tidyverse way to change the type using mutate

#changing factor levels
df <- starwars
df$sex <- as.factor(df$sex)
levels(df$sex)

df <- df|> mutate(sex=factor(sex,
                            levels=c("male","female","hermaphroditic","none") 
                            ))
# changes the order of levels from general alphabetic,
#so now levels will treat like male comes first and then in the order written
# nothing changes in the actual data, it is like telling male is 1 and so on


#filter rows
starwars |> select(mass,sex) |> filter(mass< 55 & sex=="male")
# since it is pipe select comes first then filter


#Recode data
starwars |> select(sex) |>  mutate(sex=recode(sex,
                                              "male"="man",
                                              "female"="woman"))

#dealing with missing data
mean(starwars$height ,na.rm=TRUE) # generates mean without considering na

distinct(friends) # gives the distinct rows

################################manipulate#####################################
starwars |> mutate(height_m = height/100) |> select(name, height,height_m)

#conditional change
starwars |> 
  mutate(height_m=height/100) |> 
  select(name, height, height_m) |> 
  mutate(tallness = 
           if_else(height_m<1, 
                   "short",
                   "tall") )

# reshape data with pivot wider
#install.packages("gapminder")
library(gapminder)
View(gapminder)

data <- select(gapminder, country, year, lifeExp) # 1st argument becomes from dataset
View(data)

wide_data <- data |> pivot_wider(names_from=year,values_from = lifeExp) # convert years into columns
View(wide_data) # country stay 1 per row and years become columns and thier values will be lifeExp

long_data <- wide_data |> pivot_longer(2:13,names_to="year",values_to = "lifeExp") # convert columns 2 to 13 into single column
View(long_data) # all the year columns become 1 column with repeating country, 
#and the lifeExp values will be mappped to proper country and year 

#############################Describe data######################################
View(msleep)

#Range/Spread
min(msleep$awake)
max(msleep$awake)
range(msleep$awake)
IQR(msleep$awake)

#centrality
mean(msleep$awake)
median(msleep$awake)

#variance
var(msleep$awake)

summary(msleep$awake) #min, max and all the quartiles

msleep |> select(awake,sleep_total) |> summary() # summary for 2 variables

#custom summary
# so "vore" wise get the statistics as per defined columns and their functions
msleep |> 
  drop_na(vore) |> 
  group_by(vore) |> 
  summarise(lower=min(sleep_total),
            Average=mean(sleep_total),
            Upper=max(sleep_total),
            Difference = max(sleep_total) - min(sleep_total)) |> 
  arrange(Average) |> 
  View()

#create table - basically count in each categoty
table(msleep$vore)

msleep |>
  select(vore, order) |> 
  filter(order %in% c("Rodentia","Primates")) |> 
  table()
# creates a count table for each of order in Rodentia or pirmates inside each 
# of vroe category

##########################visualization#########################################
plot(pressure)

# the grammar of graphics
  # data
  # mapping
  # geometry

# barplot - aes is asthetics
ggplot(data = starwars,
       mapping = aes(x=gender) ) + geom_bar()
#here '+' is the pipe operation

#histogram - piping helps manipulate before doing ggplot
starwars |> 
  drop_na(height) |> 
  ggplot(mapping= aes(x=height)) +
  geom_histogram()

#boxplots
starwars |> 
  drop_na(height) |> 
  ggplot(aes(height))+
  geom_boxplot(fill="steelblue")+
  theme_bw()+
  labs(title= "Boxplot of height", 
       x="Height of characters")

#density plots
starwars |> 
  drop_na(height) |> 
  filter(sex %in% c('male','female')) |> 
  ggplot(aes(height,color=sex, fill=sex))+
  geom_density(alpha=0.2)+
  theme_bw() # alpha is how dark is the coloring '0' is dark, '1' is normal

#scatter plot
starwars |> 
  filter(mass<200 & sex %in% c('male','female')) |> 
  ggplot(aes(height, mass, color=sex, fill=sex)) +
  geom_point(size=5, alpha=0.3)+
  theme_minimal() +
  labs(title = "Height and mass by sex")


#smoothed model
starwars |> 
  filter(mass<200 & sex %in% c('male','female')) |> 
  ggplot(aes(height, mass, color=sex)) +
  geom_point(size=5, alpha=0.3)+
  geom_smooth()+   # creates a smooth linear model over the data plot, grey around is standard error
  facet_wrap(~sex)+
  theme_bw() +
  labs(title = "Height and mass by sex")


########################Statistical analyzing###################################
#hypothesis testing
#t-test

library(gapminder)
View(gapminder)
names(gapminder)
#t_test_plot

gapminder |> filter(continent %in% c("Africa","Europe")) |> 
  t.test(lifeExp ~ continent, data = _)

#anova
gapminder |> 
  filter(year==2007) |> 
  filter(continent %in% c("Americas","Europe","Asia")) |> 
  aov(lifeExp ~ continent, data=_) |> 
  summary()

gapminder |> 
  filter(year==2007) |> 
  filter(continent %in% c("Americas","Europe","Asia")) |> 
  aov(lifeExp ~ continent, data=_) |> 
  TukeyHSD() #considers each of pairs and gives adjusted p value

gapminder |> 
  filter(year==2007) |> 
  filter(continent %in% c("Americas","Europe","Asia")) |> 
  aov(lifeExp ~ continent, data=_) |> 
  TukeyHSD() |>  #considers each of pairs and gives adjusted p value
  plot()

#chi-squared
head(iris)

flowers <- iris |> mutate(size=cut(Sepal.Length,
                                   breaks=3,
                                   labels=c("small","medium","large"))) |> 
  select(Species, size)


#chi squared goodness of fit
flowers |>  select(size) |>  table() |>  chisq.test()

#chi squared test of independence
flowers |> table() |> chisq.test()

#linear model
head(cars, 10)

cars |> lm(dist ~ speed, data=_) |> summary()


###################Reading and writing files ###################################
library(readr)
parks_and_rec_dataset <- read_csv("parks_and_rec_dataset.csv")
View(parks_and_rec_dataset)



