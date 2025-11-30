% Define the alphabet characters (lowercase 'a' to 'z')
alphabet = 'a':'z';

% Define additional characters used in encoding
additionalChars = [' ', '.', ',', '!', '"', ';'];

% Combine alphabet and additional characters into one array
chars = [alphabet, additionalChars];

% Initialize a cell array to hold the character-to-binary mappings
% Mapset will have 2 rows and 32 columns
% Row 1: Stores characters, Row 2: Stores corresponding binary strings
Mapset = cell(2, 32);

% Loop through each of the 32 characters to create mappings
for i = 1:32
    % Store the character in the first row of Mapset
    Mapset{1, i} = chars(i);
    
    % Convert the index (i-1) to a 5-bit binary string and store in the second row
    Mapset{2, i} = dec2bin(i - 1, 5);
end



