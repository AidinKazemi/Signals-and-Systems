clc
close all;
clear;

% section 1
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'select the image');

picture=imread([path,file]);

% section 2
picture=imresize(picture,[300 500]);

% section 3
picture = mygrayfun(picture);

% section 4
picture = mybinaryfun(picture,100);
%imshow(picture);

% section 5
picture = myremovecom(picture,300);
%imshow(picture);

% section 5.5
dif_pic = myremovecom(picture,2500);
picture = picture - dif_pic;
imshow(picture);

% section 6
[segmented_pic,num_seg] = mysegmentation(picture);
% show_segments(segmented_pic);

% section 7
final_output = find_plate_letters('files/p1/Map_Set',segmented_pic,picture,num_seg);

% section 8
write_plate(final_output,'files/result/number_Plate_P3.txt');
