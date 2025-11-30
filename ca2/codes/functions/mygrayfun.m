function gs_im = mygrayfun(rgb_im)
    % RGB channels
    red = rgb_im(:,:,1);
    green = rgb_im(:,:,2);
    blue = rgb_im(:,:,3);
    
    % grayscale formula
    gs_im = red * 0.299 + green * 0.587 + blue * 0.114;
end


