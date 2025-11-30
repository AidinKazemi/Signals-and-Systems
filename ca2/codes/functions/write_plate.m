function write_plate(final_output, out_path)
    file = fopen(out_path, 'wt'); % Open the specified file for writing text
    fprintf(file, '%s\n', final_output); % Write the output string to the file, one entry per line
    fclose(file); % Close the file after writing
    winopen(out_path); % Open the file in the default text editor
end


