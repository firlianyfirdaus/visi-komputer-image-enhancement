clc;
clear;
close all;

% INPUT CITRA
img = imread('barbara.jpg');

if size(img,3)==1
    img = repmat(img,[1 1 3]);
end

img = im2double(img);

% MENAMBAHKAN GAUSSIAN NOISE
variance = 0.01;
sigma = sqrt(variance);

noise = sigma * randn(size(img));

noisy_img = img + noise;

noisy_img(noisy_img > 1) = 1;
noisy_img(noisy_img < 0) = 0;

% KERNEL GAUSSIAN 3x3
kernel_gaussian = [1 2 1;
                   2 4 2;
                   1 2 1];

kernel_gaussian = kernel_gaussian / sum(kernel_gaussian(:));

% KERNEL SHARPENING
kernel_sharp = [0 -1 0;
               -1 5 -1;
                0 -1 0];

% METODE 1 GAUSSIAN BLUR + SHARPENING
gaussian_result = zeros(size(noisy_img));

for channel = 1:3

    padded = padarray(noisy_img(:,:,channel),[1 1],'replicate');

    [rows, cols] = size(noisy_img(:,:,channel));

    for i = 1:rows
        for j = 1:cols

            region = padded(i:i+2 , j:j+2);

            gaussian_result(i,j,channel) = ...
                sum(sum(region .* kernel_gaussian));

        end
    end

end

method1 = zeros(size(gaussian_result));

for channel = 1:3

    padded = padarray(gaussian_result(:,:,channel),[1 1],'replicate');

    [rows, cols] = size(gaussian_result(:,:,channel));

    for i = 1:rows
        for j = 1:cols

            region = padded(i:i+2 , j:j+2);

            method1(i,j,channel) = ...
                sum(sum(region .* kernel_sharp));

        end
    end

end

method1(method1 > 1) = 1;
method1(method1 < 0) = 0;

% METODE 2 MEDIAN FILTER + SHARPENING
median_result = zeros(size(noisy_img));

for channel = 1:3

    padded = padarray(noisy_img(:,:,channel),[1 1],'replicate');

    [rows, cols] = size(noisy_img(:,:,channel));

    for i = 1:rows
        for j = 1:cols

            region = padded(i:i+2 , j:j+2);

            values = region(:);

            values = sort(values);

            median_result(i,j,channel) = values(5);

        end
    end

end

method2 = zeros(size(median_result));

for channel = 1:3

    padded = padarray(median_result(:,:,channel),[1 1],'replicate');

    [rows, cols] = size(median_result(:,:,channel));

    for i = 1:rows
        for j = 1:cols

            region = padded(i:i+2 , j:j+2);

            method2(i,j,channel) = ...
                sum(sum(region .* kernel_sharp));

        end
    end

end

method2(method2 > 1) = 1;
method2(method2 < 0) = 0;


% MSE 
error1 = (img - method1).^2;
mse1 = sum(error1(:)) / numel(error1);

error2 = (img - method2).^2;
mse2 = sum(error2(:)) / numel(error2);

% PSNR 
MAX = 1;

psnr1 = 10 * log10((MAX^2)/mse1);
psnr2 = 10 * log10((MAX^2)/mse2);

% HASIL NUMERIK
fprintf('\n');
fprintf('=========================================\n');
fprintf('HASIL PERBANDINGAN METODE\n');
fprintf('=========================================\n');

fprintf('\nMETODE 1 : Gaussian Blur + Sharpening\n');
fprintf('MSE  = %.8f\n',mse1);
fprintf('PSNR = %.4f dB\n',psnr1);

fprintf('\nMETODE 2 : Median Filter + Sharpening\n');
fprintf('MSE  = %.8f\n',mse2);
fprintf('PSNR = %.4f dB\n',psnr2);

% MENENTUKAN METODE TERBAIK
if psnr1 > psnr2

    fprintf('\nMETODE TERBAIK:\n');
    fprintf('Gaussian Blur + Sharpening\n');

else

    fprintf('\nMETODE TERBAIK:\n');
    fprintf('Median Filter + Sharpening\n');

end

% VISUALISASI
figure('Name','Perbandingan Metode Image Enhancement',...
       'NumberTitle','off');

subplot(2,3,1)
imshow(img)
title('Original Image')

subplot(2,3,2)
imshow(noisy_img)
title('Noisy Image')

subplot(2,3,3)
imshow(gaussian_result)
title('Gaussian Blur')

subplot(2,3,4)
imshow(median_result)
title('Median Filter')

subplot(2,3,5)
imshow(method1)
title({
'Gaussian + Sharpening'
sprintf('PSNR = %.2f dB',psnr1)
sprintf('MSE = %.5f',mse1)
})

subplot(2,3,6)
imshow(method2)
title({
'Median + Sharpening'
sprintf('PSNR = %.2f dB',psnr2)
sprintf('MSE = %.5f',mse2)
})