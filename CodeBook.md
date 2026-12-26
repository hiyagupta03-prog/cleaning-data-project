# Code Book

## Data source
UCI Human Activity Recognition Using Smartphones. 30 volunteers wore a Samsung Galaxy S II on the waist.
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## Identifiers
- subject: volunteer number, 1 to 30
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

## Variables
- Time / Frequency: time or frequency domain signal
- Body / Gravity: body movement or gravity part
- Accelerometer / Gyroscope: sensor used
- Jerk: rate of change of the signal
- Magnitude: overall size of the signal
- Mean / StandardDeviation: statistic calculated
- X, Y, Z: direction

## Transformations
Merged train and test data, selected mean and standard deviation columns, named the activities, renamed variables, and averaged by subject and activity.

## Units
No units, because the source values are scaled between -1 and 1.