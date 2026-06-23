%An implementation of the "VIRTUE: Color correction 
%guided virtual exposure based underwater image enhancement"
%
% If you use this code, please cite the following paper:

% @article{kaplan2026virtue,
%   title={VIRTUE: Color correction guided virtual exposure based underwater image enhancement},
%   author={Kaplan, Nur H{\"u}seyin and Kucuk, Sefa and Severoglu, Nagihan and Demir, Yasin},
%   journal={Journal of Visual Communication and Image Representation},
%   pages={104870},
%   year={2026},
%   publisher={Elsevier}
% }

clc;
clear all;
close all;

addpath(genpath(fullfile(pwd,'Method')));

inputDir = fullfile(pwd, "input");
outputDir = fullfile(pwd, "results");

if ~exist(outputDir, "dir")
    mkdir(outputDir);
end

files = [ ...
    dir(fullfile(inputDir, "*.png")); ...
    dir(fullfile(inputDir, "*.jpg")); ...
    dir(fullfile(inputDir, "*.jpeg")) ...
];

numImages = length(files);

n = 5;
max_luminosity = 100;

for k = 1:numImages

    img = imread(fullfile(files(k).folder, files(k).name));

    L = imguidedfilter(img);
    H0 = img - L;

    CC = uint8(CTCS(img).*255);
    virtual = generate_gamma(CC, n);

    RGBfinal = zeros(size(im2double(img)));

    for i = 1:n

        virtualImg = virtual(:,:,:,i);
        virtualImg = im2double(virtualImg./255);

        L_virtual = imguidedfilter(virtualImg);

        LAB = rgb2lab(L_virtual);

        LAB(:,:,1) = adapthisteq( ...
            LAB(:,:,1)./max_luminosity, ...
            "NumTiles", [4 4], ...
            "ClipLimit", 0.04) .* max_luminosity;

        RGB = lab2rgb(LAB);

        RGBfinal = RGBfinal + RGB;

    end

    RGBfinal = RGBfinal ./ n;

    H = double(H0);

    final = RGBfinal + H./255;

    aaa = im2uint8(final);

    imshow(final)
    drawnow

    [~, name, ~] = fileparts(files(k).name);
    imwrite(final, fullfile(outputDir, name + "_enhanced.jpg"));

end