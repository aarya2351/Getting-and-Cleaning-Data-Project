# run_analysis.R

# Step 1: Load data
features <- read.table("features.txt")
activity_labels <- read.table("activity_labels.txt")

X_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

X_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

# Step 2: Merge datasets
X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

data <- cbind(subject, y, X)

# Step 3: Label columns
colnames(data) <- c("subject", "activity", features$V2)

# Step 4: Extract mean and std measurements
data_subset <- data[, c(TRUE, TRUE, grepl("mean\\(\\)|std\\(\\)", names(data)[-c(1,2)]))]

# Step 5: Use descriptive activity names
data_subset$activity <- factor(data_subset$activity,
                               levels = activity_labels$V1,
                               labels = activity_labels$V2)

# Step 6: Clean variable names
names(data_subset) <- gsub("^t", "Time", names(data_subset))
names(data_subset) <- gsub("^f", "Frequency", names(data_subset))
names(data_subset) <- gsub("Acc", "Accelerometer", names(data_subset))
names(data_subset) <- gsub("Gyro", "Gyroscope", names(data_subset))
names(data_subset) <- gsub("Mag", "Magnitude", names(data_subset))
names(data_subset) <- gsub("BodyBody", "Body", names(data_subset))

# Step 7: Create tidy dataset with averages
library(dplyr)

tidy_data <- data_subset %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean))

# Step 8: Export tidy dataset
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)