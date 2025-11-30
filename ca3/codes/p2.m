clearvars
clc


% Load the main image and the template image
mainImg = imread('PCB.jpg');
templateImg = imread('IC.png');

% Convert both images to grayscale
mainImgGray = im2gray(mainImg);
templateImgGray = im2gray(templateImg);

% Create the 180-degree flipped template
flippedTemplateImgGray = imrotate(templateImgGray, 180);

% Apply normalized cross-correlation for both templates
correlation1 = normxcorr2(templateImgGray, mainImgGray);
correlation2 = normxcorr2(flippedTemplateImgGray, mainImgGray);

% Threshold for peak detection
threshold = 0.5 * max(max(correlation1(:)), max(correlation2(:)));

% Find all peaks above the threshold for both correlations
[ypeaks1, xpeaks1] = find(correlation1 >= threshold);
[ypeaks2, xpeaks2] = find(correlation2 >= threshold);

% Initialize list of detected patterns
detectedPatterns = [];

% Filter peaks to avoid overlapping detections in the original orientation
for k = 1:length(xpeaks1)  % Iterate over each detected peak in the original orientation
    % Calculate offsets by subtracting the template image dimensions
    yOffset = ypeaks1(k) - size(templateImgGray, 1);  % Y offset
    xOffset = xpeaks1(k) - size(templateImgGray, 2);  % X offset
    
    % Check if detectedPatterns is empty or if the new offset does not overlap with existing patterns
    if isempty(detectedPatterns) || ...
       all(sqrt(sum((detectedPatterns - [xOffset, yOffset]).^2, 2)) > size(templateImgGray, 1))
        % If no overlap is found, add the new offset to detectedPatterns
        detectedPatterns = [detectedPatterns; xOffset, yOffset];
    end
end

% Filter peaks to avoid overlapping detections in the flipped orientation
for k = 1:length(xpeaks2)  % Iterate over each detected peak in the flipped orientation
    % Calculate offsets for the flipped template
    yOffset = ypeaks2(k) - size(flippedTemplateImgGray, 1);  % Y offset
    xOffset = xpeaks2(k) - size(flippedTemplateImgGray, 2);  % X offset
    
    % Check if detectedPatterns is empty or if the new offset does not overlap with existing patterns
    if isempty(detectedPatterns) || ...
       all(sqrt(sum((detectedPatterns - [xOffset, yOffset]).^2, 2)) > size(flippedTemplateImgGray, 1))
        % If no overlap is found, add the new offset to detectedPatterns
        detectedPatterns = [detectedPatterns; xOffset, yOffset];
    end
end


% Display the main image with detected patterns highlighted
figure;
imshow(mainImg);
hold on;
for k = 1:size(detectedPatterns, 1)
    rectangle('Position', [detectedPatterns(k, 1), detectedPatterns(k, 2), size(templateImgGray, 2), size(templateImgGray, 1)], 'EdgeColor', 'r');
end
title('Detected Patterns');
hold off;
