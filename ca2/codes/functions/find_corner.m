function  upper_left_corner = find_corner(mainImg,num)

    templateImg=imread('files/p3/pattern.jpg');
    % Convert both images to grayscale
    mainImgGray = im2gray(mainImg);
    templateImgGray = im2gray(templateImg);

    bestCorr = -Inf;
    bestRect = [];

    % Loop over different scales
    for scale = 0.5:0.5:10
        % Resize the template
        scaledTemplate = imresize(templateImgGray, scale);
        % Ensuring that pattern is smaller than picture
        if size(scaledTemplate, 1) < size(mainImgGray, 1) && size(scaledTemplate, 2) < size(mainImgGray, 2)
            % Apply normalized cross-correlation
            correlation = normxcorr2(scaledTemplate, mainImgGray);        
            % Find the peak correlation
            [maxCorr, maxIndex] = max(abs(correlation(:)));
            if maxCorr > bestCorr
                bestCorr = maxCorr;
                [yPeak, xPeak] = ind2sub(size(correlation), maxIndex(1));
                yOffset = yPeak - size(scaledTemplate, 1);
                xOffset = xPeak - size(scaledTemplate, 2);
                bestRect = [xOffset, yOffset, size(scaledTemplate, 2), size(scaledTemplate, 1)];
            end
        end
    end

    figure;
    imshow(mainImg);
    hold on;
    rectangle('Position', bestRect, 'EdgeColor', 'r');
    title("Detected Pattern at Best Scale for image");

    imwrite(mainImg,sprintf("files/result/frame%d.png",num));

    % Find the plate according to founded pattern
    upper_left_corner = [bestRect(1),bestRect(2)];
end