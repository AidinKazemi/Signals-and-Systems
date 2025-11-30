function decoded_msg = decoding(coded_pic, mapset)

% Read the encoded grayscale image
imgGray = imread(coded_pic);

% Initialize variables for tracking the maximum variance and best box location
maxVariance = -Inf;
bestBox = [];
[rows, cols] = size(imgGray);  % Get dimensions of the image

% Loop over the image using a sliding 25x25 window to find the area with maximum variance
for i = 1:25:(rows - 24)
    for j = 1:25:(cols - 24)
        % Extract a 25x25 window from the current position
        window = imgGray(i:i+24, j:j+24);
        
        % Calculate the variance of pixel intensities within the window
        variance = var(double(window(:)));
        
        % Update the maximum variance and location of the best box if needed
        if variance > maxVariance
            maxVariance = variance;
            bestBox = [i, j];
        end
    end
end

% Define the top-left corner coordinates of the selected 25x25 box
i = bestBox(1);  % Row index
j = bestBox(2);  % Column index

% Initialize an empty list to store linear indices of pixels in the selected 25x25 square
indices = [];

% Loop through the 25x25 square to calculate linear indices for each pixel
for m = 0:24
    for n = 0:24
        idx = sub2ind([rows, cols], i + m, j + n);  % Convert 2D index to linear index
        indices = [indices, idx];  % Append index to the list
    end
end

% Display the top-left corner coordinates of the selected 25x25 box
disp(['Top-left corner of the 25x25 box: (', num2str(bestBox(1)), ', ', num2str(bestBox(2)), ')']);

% Initialize an empty array to hold the decoded binary message
DcodedMessageBin = [];
flag = 1;  % Control flag for decoding loop
ind = 1;   % Initialize index for reading pixel values

% Start decoding the embedded message
while flag
    characterbin = zeros(1, 5);  % Initialize array to hold binary character bits

    % Extract 5 bits (1 bit per pixel) to decode one character
    for cont = 1:5
        vals = imgGray(indices(ind));     % Get pixel value from the image
        vals1 = dec2bin(vals);            % Convert pixel value to binary
        characterbin(cont) = str2double(vals1(end));  % Extract least significant bit
        ind = ind + 1;  % Move to the next pixel
    end

    % Convert the binary array to a decimal number (character index in mapset)
    num = sum(characterbin .* (2.^(4:-1:0))) + 1;

    % Check if the decoded character is the message terminator (';')
    if strcmp(mapset(1, num), ';')
        flag = 0;  % Terminate decoding loop if end character is reached
    else
        % Append the decoded character to the message array
        DcodedMessageBin = [DcodedMessageBin, mapset(1, num)];
    end
end

% Convert the decoded binary message to a string for easy reading
decoded_msg = string(DcodedMessageBin);
disp(decoded_msg)  % Display the decoded message


% % Read the grayscale image
% imgGray = imread(coded_pic);
% [rows, cols] = size(imgGray);

% % Define the top-left corner of the 25x25 box
% bestBox = [1, 1];  % Set top-left corner to (1, 1)

% % Row and column indices for the box
% i = bestBox(1);
% j = bestBox(2);

% % Initialize the list of indices for the 25x25 square
% indices = [];

% % Loop over the 25x25 square to compute indices
% for m = 0:24
%     for n = 0:24
%         idx = sub2ind([rows, cols], i + m, j + n);
%         indices = [indices, idx];
%     end
% end

% % Initialize decoded message storage
% DcodedMessageBin = [];
% flag = 1; 
% ind = 1;

% % Decode the message from the image
% while flag
%     characterbin = zeros(1, 5);
%     for cont = 1:5
%         vals = imgGray(indices(ind));
%         vals1 = dec2bin(vals);
%         characterbin(cont) = str2double(vals1(end));
%         ind = ind + 1;        
%     end
%     % Convert binary character to index in mapset
%     num = sum(characterbin .* (2 .^ (4:-1:0))) + 1;
%     if strcmp(mapset(1, num), ';')
%         flag = 0;  % Stop if delimiter ';' is found
%     else
%         DcodedMessageBin = [DcodedMessageBin, mapset(1, num)];
%     end
% end

% % Convert the decoded message to a string and display it
% decoded_msg = string(DcodedMessageBin);
% disp('Decoded Message:');
% disp(decoded_msg);

end