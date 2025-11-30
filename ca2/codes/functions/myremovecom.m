function filtered_im = myremovecom(input_im, min_size)

    [row, col] = find(input_im == 1); % Find indices of non-zero elements (i.e., the 1's)
    POINTS = [row'; col']; % Transpose so we make a 2 x N matrix, with each column representing a point
    POINTS_NUM = size(POINTS, 2); % Size of the second dimension, i.e., number of points

    filtered_im = zeros(size(input_im)); % Define filtered_im
    initpoint = POINTS(:, 1); % Row and column of the first point (initial point)
    POINTS(:, 1) = []; % Remove the first point from POINTS
    POINTS_NUM = POINTS_NUM - 1; 
    CurrectObject = [initpoint]; 
 
    while POINTS_NUM > 0 
        
        [POINTS, newPoints] = close_points(initpoint, POINTS); 
        newPoints_len = size(newPoints, 2); 
        CurrectObject = [CurrectObject newPoints]; % Add new points to the current object
    
        while newPoints_len > 0 
                initpoint = newPoints(:, 1); % Take the first new point as the next initpoint
                newPoints(:, 1) = []; % Remove this point from newPoints
                [POINTS, newPoints2] = close_points(initpoint, POINTS); 
                CurrectObject = [CurrectObject newPoints2]; 
                newPoints = [newPoints newPoints2]; % Append the new points to be processed
                newPoints_len = size(newPoints, 2); % Update the number of new points
        end

        % If the size of the current object is greater than or equal to min_size, keep it
        if size(CurrectObject, 2) >= min_size
            % Convert the object back to image coordinates and set to 1 in filtered_im
            for k = 1:size(CurrectObject, 2)
                filtered_im(CurrectObject(1, k), CurrectObject(2, k)) = 1;
            end
        end
    
        POINTS_NUM = size(POINTS, 2); % Update the number of remaining points
        if POINTS_NUM > 0
            initpoint = POINTS(:, 1); % Set a new initpoint if points remain
            CurrectObject = initpoint; % Reset CurrectObject with the new initpoint
        end
    end
end
