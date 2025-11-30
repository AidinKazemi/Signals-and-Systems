function coded_pic = coding(message, gpic, mapset)

% Read the grayscale image from file
imgGray = imread(gpic);

% Initialize variables for tracking the maximum variance and best box location
maxVariance = -Inf;
bestBox = [];
[rows, cols] = size(imgGray);  % Get the dimensions of the image

% Loop over the image with a sliding 25x25 window to find the area with maximum variance
for i = 1:25:(rows - 24)
    for j = 1:25:(cols - 24)
        % Extract a 25x25 window from the image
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

% Set the top-left corner coordinates of the selected 25x25 box
i = bestBox(1);  % Row index
j = bestBox(2);  % Column index

% Initialize an empty list to store linear indices of pixels in the selected 25x25 square
indices = [];

% Loop through the 25x25 square and calculate linear indices for each pixel
for m = 0:24
    for n = 0:24
        idx = sub2ind([rows, cols], i + m, j + n);  % Convert 2D index to linear index
        indices = [indices, idx];  % Append index to the list
    end
end

% Display the top-left corner of the selected 25x25 box
disp(['Top-left corner of the 25x25 box: (', num2str(bestBox(1)), ', ', num2str(bestBox(2)), ')']);

% Convert the message into a binary sequence for encoding
message_len = length(message);
message_bin = cell(1, message_len);

% Check if the message length is within the allowed limit
if (message_len > 125)
    disp("Message longer than limit");
else
    % Convert each character in the message to binary using the mapset
    for i = 1:message_len
        ch = message(i);  % Current character in the message
        index = strcmp(ch, mapset(1, :));  % Find character in the mapset
        message_bin{i} = mapset{2, index};  % Get binary representation from mapset
    end
    
    % Concatenate the binary message parts into a single binary sequence
    binarymessage = cell2mat(message_bin);
    binarymessage_len = length(binarymessage);
    
    % Copy the original image to embed the binary message
    coded_pic = imgGray;
    
    % Embed the binary message in the least significant bit of each pixel in the selected area
    for i = 1:binarymessage_len
        vals = imgGray(indices(i));  % Get pixel value
        valsbin = dec2bin(vals);     % Convert pixel value to binary
        valsbin1 = valsbin;
        valsbin1(end) = binarymessage(i);  % Replace the last bit with the message bit
        coded_pic(indices(i)) = bin2dec(valsbin1);  % Update pixel with modified binary value
    end

    % Calculate and display the difference between the modified and original images for verification
    d = coded_pic - imgGray;
    disp(sum(sum(d)));  % Sum of differences to confirm


% % Read the grayscale image
% imgGray = imread(gpic);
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

% % Message encoding
% message_len = length(message);
% message_bin = cell(1, message_len);
% if message_len > 125
%     disp("Message longer than limit");
% else
%     for i = 1:message_len
%         ch = message(i);
%         index = strcmp(ch, mapset(1, :));
%         message_bin{i} = mapset{2, index};
%     end

%     % Concatenate binary message into a single binary string
%     binarymessage = cell2mat(message_bin);
%     binarymessage_len = length(binarymessage);

%     % Copy the grayscale image to encode the message
%     coded_pic = imgGray;
%     for i = 1:binarymessage_len
%         vals = imgGray(indices(i));
%         valsbin = dec2bin(vals);
%         valsbin1 = valsbin;
%         valsbin1(end) = binarymessage(i);  % Modify the last bit with the binary message
%         coded_pic(indices(i)) = bin2dec(valsbin1);
%     end
    
%     % Calculate and display the difference for verification
%     d = coded_pic - imgGray;
%     disp(sum(sum(d)));
% end

end