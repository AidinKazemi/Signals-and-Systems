function final_output = find_plate_letters_farsi(mapset_path, segmented_pic, picture, num_seg,seg_size)
    image_dataset = load_mapset(mapset_path); % Load the dataset of images from the specified path
    totalLetters = size(image_dataset, 2); % Get the total number of letter images in the dataset

    final_output = []; % Initialize an empty array to store detected letters

    for i = 1:num_seg % Loop through each segmented region
        [r, c] = find(segmented_pic == i); % Find the coordinates of the current segment
        Y = picture(min(r):max(r), min(c):max(c)); % Extract the region from the original picture
        Y = imresize(Y, seg_size); % Resize the extracted region to match the dataset size

        ro = zeros(1, totalLetters); % Preallocate a vector for correlation coefficients
        for k = 1:totalLetters % Loop through each letter in the dataset   
            ro(k) = corr2(image_dataset{1, k}, Y); % Calculate correlation with the current letter image
        end

        % uncomment if you want to see the graph of ro for your required element:
        % if (i == 5)
        %     figure
        %     t = 1:1:totalLetters;
        %     plot(t, ro); % Plot 'ro' as a function of 't'
        %     xlabel('Index'); % Label for the x-axis (optional)
        %     ylabel('Ro value'); % Label for the y-axis (optional)
        %     title(sprintf('Plot of Ro for element %d',i)); % Title for the graph using sprintf for formatting
        % end

        [MAXRO, pos] = max(ro); % Find the maximum correlation and its position
        if MAXRO > 0.45 % Check if the correlation exceeds the threshold
            out = image_dataset{2, pos}; % Get the corresponding letter from the dataset       
            
            if (out ~= 48 || (i == num_seg || i == num_seg - 1))
                final_output = [final_output out]; % Append the detected letter to the final output
            end 
        end
    end
end

