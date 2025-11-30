clearvars
clc

FORMAT = ".png";
FILE_TO_READ = 'Amsterdam';
GRAY_FILE = FILE_TO_READ + "_gray" + FORMAT;
MESSAGE = 'signal';
ENCODED_FILE = FILE_TO_READ + "_encoded" + FORMAT;

ars_pic = imread(FILE_TO_READ + FORMAT);
ars_gray = rgb2gray(ars_pic);

imwrite(ars_gray,GRAY_FILE);

alphabet = 'a':'z';
additionalChars = [' ', '.', ',', '!', '"', ';'];
chars = [alphabet, additionalChars];

Mapset = cell(2,32);
for i = 1:32
    Mapset{1, i} = chars(i);
    Mapset{2, i} = dec2bin(i-1, 5);
end

coded_pic = coding(MESSAGE, GRAY_FILE, Mapset);

figure;
subplot(1,2,1);
imshow(ars_gray);
title('Original PIC');
subplot(1,2,2);
imshow(coded_pic);
title('Coded PIC');