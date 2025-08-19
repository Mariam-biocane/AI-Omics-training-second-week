dir.create("Meta_Data_Analysis")
setwd("Meta_Data_Analysis")
dir.create("height")
dir.create("gender")
dir.create("age")
dir.create("weight")
raw_meta_data <- read.csv(file.choose())
View(raw_meta_data)
clean_meta_data <- raw_meta_data[,-1]
View(clean_meta_data)
for (i in 1:ncol(clean_meta_data)) {
  if(is.character(clean_meta_data[[i]])){
    clean_meta_data[[i]] <- as.factor(clean_meta_data[[i]])
  }
}
# converting gender into 1 for female, 0 for male
clean_meta_data$gender_num <- ifelse(clean_meta_data$gender == "Female", 1, 0)
clean_meta_data <- clean_meta_data[, -2]
str(clean_meta_data)
str(raw_meta_data)
sorted_age <- sort(clean_meta_data$age, decreasing = TRUE)
str(sorted_age)
sorted_age2 <- sort(clean_meta_data$age, decreasing = FALSE)
str(sorted_age2)
mean(clean_meta_data$age)
summary(clean_meta_data)
plot(clean_meta_data$age)
hist(clean_meta_data$age)
barplot(clean_meta_data$age)
save.image(file = "full_workspace.RData")
