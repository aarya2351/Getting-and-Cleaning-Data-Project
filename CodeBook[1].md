# CodeBook

## Dataset
Human Activity Recognition Using Smartphones Dataset

## Variables

- subject: ID of the subject (1–30)
- activity: Type of activity performed
  - WALKING
  - WALKING_UPSTAIRS
  - WALKING_DOWNSTAIRS
  - SITTING
  - STANDING
  - LAYING

- Features:
  All variables are measurements of mean and standard deviation
  of accelerometer and gyroscope signals.

## Transformations

1. Merged training and test datasets
2. Extracted only mean() and std() measurements
3. Replaced activity numbers with descriptive names
4. Renamed variables for clarity
5. Created a tidy dataset with average of each variable
   for each activity and each subject