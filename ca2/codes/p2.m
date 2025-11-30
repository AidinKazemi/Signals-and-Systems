clc
close all;
clear;

% section 1
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'select the image');

picture=imread([path,file]);

% section 2
picture=imresize(picture,[300 500]);

% section 3
picture = rgb2gray(picture);

% section 4
picture = ~imbinarize(picture);
%imshow(picture);

% section 5
picture = bwareaopen(picture,500);
% imshow(picture);

% section 5.5
dif_pic = bwareaopen(picture,5500);
picture = picture - dif_pic;
imshow(picture);

% section 6
[segmented_pic,num_seg] = bwlabel(picture);
% show_segments(segmented_pic);

% section 7
final_output = find_plate_letters_farsi('files/p2/mapset',segmented_pic,picture,num_seg,[100,80]);

% section 8
write_plate(final_output,'files/result/number_Plate_farsi_P2.txt');
