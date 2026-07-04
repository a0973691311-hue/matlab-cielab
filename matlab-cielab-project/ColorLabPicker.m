function ColorLabPicker
% ColorLabPicker lets a user inspect CIELAB values and compare color difference.

    clc;
    close all;

    [fileName, folderName] = uigetfile( ...
        {'*.jpg;*.jpeg;*.png;*.bmp;*.tif;*.tiff', 'Image Files'}, ...
        'Select an image');

    if isequal(fileName, 0)
        disp('No image selected.');
        return;
    end

    imagePath = fullfile(folderName, fileName);
    rgbImage = imread(imagePath);

    if size(rgbImage, 3) == 1
        rgbImage = repmat(rgbImage, [1, 1, 3]);
    end

    labImage = rgb2lab(im2double(rgbImage));

    mode = menu('Select mode', ...
        'Inspect one point CIELAB', ...
        'Measure color difference between two points');

    if mode == 0
        disp('No mode selected.');
        return;
    end

    fig = figure('Name', 'CIELAB Image Picker', 'NumberTitle', 'off');
    imshow(rgbImage);
    title('Click on the image');
    hold on;

    switch mode
        case 1
            inspectSinglePoint(labImage, fig);
        case 2
            compareTwoPoints(labImage, fig);
    end
end

function inspectSinglePoint(labImage, fig)
    [x, y] = pickPoints(1, labImage);
    labValue = getLabValue(labImage, x, y);

    plot(x, y, 'ro', 'MarkerSize', 10, 'LineWidth', 2);

    resultText = sprintf(['Point: (%d, %d)\n' ...
        'L* = %.2f\n' ...
        'a* = %.2f\n' ...
        'b* = %.2f'], ...
        x, y, labValue(1), labValue(2), labValue(3));

    showResult(fig, resultText, 'CIELAB Result');
end

function compareTwoPoints(labImage, fig)
    [x, y] = pickPoints(2, labImage);

    labOne = getLabValue(labImage, x(1), y(1));
    labTwo = getLabValue(labImage, x(2), y(2));
    deltaE76 = sqrt(sum((labOne - labTwo) .^ 2));

    plot(x(1), y(1), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
    plot(x(2), y(2), 'bo', 'MarkerSize', 10, 'LineWidth', 2);
    line(x, y, 'Color', 'y', 'LineWidth', 2);

    resultText = sprintf(['Point 1: (%d, %d)\n' ...
        'L* = %.2f, a* = %.2f, b* = %.2f\n\n' ...
        'Point 2: (%d, %d)\n' ...
        'L* = %.2f, a* = %.2f, b* = %.2f\n\n' ...
        'Delta E 76 = %.2f'], ...
        x(1), y(1), labOne(1), labOne(2), labOne(3), ...
        x(2), y(2), labTwo(1), labTwo(2), labTwo(3), ...
        deltaE76);

    showResult(fig, resultText, 'Color Difference Result');
end

function [x, y] = pickPoints(numberOfPoints, labImage)
    [x, y] = ginput(numberOfPoints);
    x = round(x);
    y = round(y);

    imageHeight = size(labImage, 1);
    imageWidth = size(labImage, 2);

    x = min(max(x, 1), imageWidth);
    y = min(max(y, 1), imageHeight);
end

function labValue = getLabValue(labImage, x, y)
    labValue = squeeze(labImage(y, x, :))';
end

function showResult(fig, resultText, dialogTitle)
    disp(resultText);
    annotation(fig, 'textbox', [0.02, 0.02, 0.32, 0.18], ...
        'String', resultText, ...
        'FitBoxToText', 'on', ...
        'BackgroundColor', 'white', ...
        'EdgeColor', [0.2, 0.2, 0.2], ...
        'FontName', 'Consolas');
    msgbox(resultText, dialogTitle);
end
