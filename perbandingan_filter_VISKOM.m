clc;
clear;
close all;

% INPUT CITRA
img = imread('mandrill.jpg');

if size(img,3)==1
    img = repmat(img,[1 1 3]);
end

img_double = im2double(img);

% PENAMBAHAN GAUSSIAN NOISE
noisy_img = imnoise(img_double,'gaussian',0,0.01);

% METODE 1 Gaussian Blur + Sharpening
gaussian_result = imgaussfilt(noisy_img,2);

kernel_sharp = [0 -1 0;
               -1 5 -1;
                0 -1 0];

method1 = zeros(size(gaussian_result));

for i = 1:3
    method1(:,:,i) = imfilter(gaussian_result(:,:,i), ...
                              kernel_sharp,...
                              'replicate');
end

method1 = min(max(method1,0),1);

% METODE 2 Median Filter + Sharpening
median_result = zeros(size(noisy_img));

for i = 1:3
    median_result(:,:,i) = medfilt2(noisy_img(:,:,i),[3 3]);
end

method2 = zeros(size(median_result));

for i = 1:3
    method2(:,:,i) = imfilter(median_result(:,:,i), ...
                              kernel_sharp,...
                              'replicate');
end

method2 = min(max(method2,0),1);

% PERHITUNGAN MSE
mse1 = mean((img_double(:)-method1(:)).^2);
mse2 = mean((img_double(:)-method2(:)).^2);

% PERHITUNGAN PSNR
psnr1 = psnr(method1,img_double);
psnr2 = psnr(method2,img_double);

% HASIL NUMERIK
fprintf('\n');
fprintf('========================================\n');
fprintf('HASIL PERBANDINGAN METODE\n');
fprintf('========================================\n');

fprintf('\nMETODE 1 : Gaussian Blur + Sharpening\n');
fprintf('PSNR = %.4f dB\n',psnr1);
fprintf('MSE  = %.6f\n',mse1);

fprintf('\nMETODE 2 : Median Filter + Sharpening\n');
fprintf('PSNR = %.4f dB\n',psnr2);
fprintf('MSE  = %.6f\n',mse2);

% MENENTUKAN METODE TERBAIK
if psnr1 > psnr2
    fprintf('\nMetode terbaik berdasarkan PSNR adalah:\n');
    fprintf('Gaussian Blur + Sharpening\n');
else
    fprintf('\nMetode terbaik berdasarkan PSNR adalah:\n');
    fprintf('Median Filter + Sharpening\n');
end

% VISUALISASI
figure('Name','Perbandingan Metode Image Enhancement',...
       'NumberTitle','off');

subplot(2,3,1);
imshow(img);
title('Original Image');

subplot(2,3,2);
imshow(noisy_img);
title('Noisy Image');

subplot(2,3,3);
imshow(gaussian_result);
title('Gaussian Blur');

subplot(2,3,4);
imshow(median_result);
title('Median Filter');

subplot(2,3,5);
imshow(method1);
title({
'Gaussian Blur + Sharpening'
sprintf('PSNR = %.2f dB',psnr1)
sprintf('MSE = %.5f',mse1)
});

subplot(2,3,6);
imshow(method2);
title({
'Median Filter + Sharpening'
sprintf('PSNR = %.2f dB',psnr2)
sprintf('MSE = %.5f',mse2)
});