
function [POINTS,newPoints]=close_points(initpoint,POINTS)
    POINTS_NUM = size(POINTS, 2); 
    % Calculate the difference between initpoint and all points in POINTS 
    DIF = repmat(initpoint, 1, POINTS_NUM) - POINTS;
    % Take the absolute value of the differences 
    DIF = abs(DIF); 
    % Find indices of points that are within a distance of 1 unit in both row and column
    ind = find(DIF(1, :) <= 1 & DIF(2, :) <= 1);
    % Extract the new points 
    newPoints = POINTS(:, ind); 
    % Remove these new points from POINTS
    POINTS(:, ind) = []; 
end

