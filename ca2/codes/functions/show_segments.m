function show_segments(seg_im)

    % Get the properties of labeled regions (connected components)
    bound_boxes = regionprops(seg_im, 'BoundingBox'); % 'bound_boxes' stores the bounding boxes
                                                      %  for each connected component
    hold on 
    % Loop through each connected component and draw its bounding box
    for n = 1:size(bound_boxes, 1)
        % Draw a rectangle around the bounding box of the nth connected component
        rectangle('Position', bound_boxes(n).BoundingBox, 'EdgeColor', 'g', 'LineWidth', 2); 
        % 'Position' specifies [x, y, width, height], 'EdgeColor' sets the rectangle's edge to green,
        %  'LineWidth' sets the thickness
    end
    hold off 
end


