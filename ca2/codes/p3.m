clc
close all;
clear;

[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'Choose an image');
s=[path,file];
mainImg=imread(s);
templateImg=imread('files/p3/pattern.jpg');
% Convert both images to grayscale
mainImgGray = im2gray(mainImg);
templateImgGray = im2gray(templateImg);

bestCorr = -Inf;
bestRect = [];

% Loop over different scales
for scale = 0.5:0.5:10
    % Resize the template
    scaledTemplate = imresize(templateImgGray, scale);
    % Ensuring that pattern is smaller than picture
    if size(scaledTemplate, 1) < size(mainImgGray, 1) && size(scaledTemplate, 2) < size(mainImgGray, 2)
        % Apply normalized cross-correlation
        correlation = normxcorr2(scaledTemplate, mainImgGray);
        % Find the peak correlation
        [maxCorr, maxIndex] = max(abs(correlation(:)));
        if maxCorr > bestCorr
            bestCorr = maxCorr;
            [yPeak, xPeak] = ind2sub(size(correlation), maxIndex(1));
            yOffset = yPeak - size(scaledTemplate, 1);
            xOffset = xPeak - size(scaledTemplate, 2);
            bestRect = [xOffset, yOffset, size(scaledTemplate, 2), size(scaledTemplate, 1)];
        end
    end
end

% Display the main image with the best detected pattern highlighted
% figure;
% imshow(mainImg);
% hold on;
% rectangle('Position', bestRect, 'EdgeColor', 'r');
% title('Detected Pattern at Best Scale');

% Find the plate according to founded pattern
x = bestRect(1);
y = bestRect(2);
width = bestRect(3) * 10.5;
height = bestRect(4) * 1.2;

% Ensure the region stays within image bounds
x = max(1, x);
y = max(1, y);
width = min(size(mainImg, 2) - x, width);
height = min(size(mainImg, 1) - y, height);

% Extract the region from the main image
plateImg = imcrop(mainImg, [x, y, width, height]);

% Display the region of interest
% figure;
% imshow(plateImg);
% title('Detected plate');

% section 2
picture=imresize(plateImg,[300 500]);

% section 3
picture = rgb2gray(picture);

% section 4
picture = ~imbinarize(picture);
%imshow(picture);

% section 5
picture = bwareaopen(picture,500);
imshow(picture);

% section 5.5
dif_pic = bwareaopen(picture,5500);
picture = picture - dif_pic;
%imshow(picture);

% section 6
[segmented_pic,num_seg] = bwlabel(picture);
%show_segments(segmented_pic);

% section 7
final_output = find_plate_letters_farsi('files/p2/mapset',segmented_pic,picture,num_seg,[100,80]);

% section 8
write_plate(final_output,'files/result/number_full_farsi_P3.txt');

