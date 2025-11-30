function TRAIN = load_mapset(file_path)
   files = dir(file_path); % Get a list of files in the specified directory
   len = length(files) - 2; % Calculate the number of files, excluding '.' and '..'
   TRAIN = cell(2, len); % Preallocate a 2xN cell array to store images and names

   for i = 1:len
      % Read the image and store it in the first row of TRAIN
      TRAIN{1, i} = imread([files(i + 2).folder, '\', files(i + 2).name]);
      % Store the first character of the image name in the second row of TRAIN
      TRAIN{2, i} = files(i + 2).name(1);
   end
end
