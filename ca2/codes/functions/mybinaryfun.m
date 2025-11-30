function bi_im = mybinaryfun(gs_im,threshold)
    % filter the image using threshold
    bi_im = ~(gs_im >= threshold);
end


