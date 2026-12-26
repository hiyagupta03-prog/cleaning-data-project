url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
download.file(url, "har.zip", mode = "wb")
unzip("har.zip")
read_har <- function(...) read.table(file.path("UCI HAR Dataset", ...))
features <- read_har("features.txt")[, 2]
activities <- read_har("activity_labels.txt")
read_set <- function(set) {
  x <- read_har(set, paste0("X_", set, ".txt"))
  names(x) <- features
  subject <- read_har(set, paste0("subject_", set, ".txt"))[, 1]
  activity <- read_har(set, paste0("y_", set, ".txt"))[, 1]
  data.frame(subject, activity, x, check.names = FALSE)
}
merged <- rbind(read_set("train"), read_set("test"))
dim(merged)   # expect 10299 563
keep <- grep("mean\\(\\)|std\\(\\)", names(merged))
selected <- merged[, c(1, 2, keep)]
dim(selected)   # expect 10299 68
selected$activity <- factor(selected$activity,
                            levels = activities[, 1], labels = activities[, 2])
table(selected$activity)
n <- names(selected)
n <- sub("^t", "Time", n)
n <- sub("^f", "Frequency", n)
n <- gsub("BodyBody", "Body", n)
n <- gsub("Acc", "Accelerometer", n)
n <- gsub("Gyro", "Gyroscope", n)
n <- gsub("Mag", "Magnitude", n)
n <- gsub("-mean\\(\\)", "Mean", n)
n <- gsub("-std\\(\\)", "StandardDeviation", n)
n <- gsub("-", "", n)
names(selected) <- n
tidy <- aggregate(. ~ subject + activity, data = selected, FUN = mean)
tidy <- tidy[order(tidy$subject, tidy$activity), ]
dim(tidy)   # expect 180 68
write.table(tidy, "tidy_data.txt", row.names = FALSE)
source("run_analysis.R")
