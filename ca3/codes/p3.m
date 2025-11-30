% Load the training and validation datasets from CSV files
diabetestraining = readtable('diabetes-training.csv');
diabetesvalidation = readtable('diabetes-validation.csv');

% 3rd part: Predict the labels for the training data using the trained model
pre_check = trainedModel.predictFcn(diabetestraining);

% Extract the true labels from the 7th column of the training data
real_labels = diabetestraining(:, 7);
array = table2array(real_labels);  % Convert true labels to array format for comparison

% Initialize counter to count correct predictions on training data
counter = 0;

% Loop through the predictions to count correct classifications
for i = 1:600
    if pre_check(i) == array(i)  % Check if prediction matches true label
        counter = counter + 1;  % Increment counter if prediction is correct
    end
end

% Calculate and display training accuracy as a percentage
accu_train = (counter / length(pre_check)) * 100;
disp(accu_train);

% 4th part: Evaluate model accuracy on validation data

% Predict labels for validation data using the trained model
check = trainedModel.predictFcn(diabetesvalidation);

% Extract true labels from the 7th column of the validation data
real_labels = diabetesvalidation(:, 7);
array = table2array(real_labels);  % Convert true labels to array format for comparison

% Initialize counter for correct predictions on validation data
counter = 0;

% Loop through predictions to count correct classifications
for i = 1:100
    if check(i) == array(i)  % Check if prediction matches true label
        counter = counter + 1;  % Increment counter if prediction is correct
    end
end

% Calculate and display validation accuracy as a percentage
accu_test = (counter / length(check)) * 100;
disp(accu_test);
