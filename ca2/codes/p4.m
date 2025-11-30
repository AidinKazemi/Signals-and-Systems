clc
close all;
clear;

% Load the video
vid = VideoReader('files/p4/vid.mp4');

% Read a specific frame (e.g., the 10th frame)
frameNumber1 = 120;
frameNumber2 = 150;
vid.CurrentTime = (frameNumber1 - 1) / vid.FrameRate;
frame1 = readFrame(vid);

vid.CurrentTime = (frameNumber2 - 1) / vid.FrameRate;
frame2 = readFrame(vid);

% Display the extracted frame
figure
subplot(1,2,1);
imshow(frame1);
title('Extracted Frame 1');

subplot(1,2,2);
imshow(frame2);
title('Extracted Frame 2');


upper_left_1 = find_corner(frame1,1);
upper_left_2 = find_corner(frame2,2);

distance = sqrt((upper_left_1(1) - upper_left_2(1)) ^ 2 + (upper_left_1(2) - upper_left_2(2)) ^ 2);  

time = 1; % video was 30fps and we chose 2 framse with distance of 30 frames in between

velocity = distance / time;

fprintf("velocity is %s px per second",velocity);

