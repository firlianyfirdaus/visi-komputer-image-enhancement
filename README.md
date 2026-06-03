# Perbandingan Metode Gaussian Blur dan Median Filter dalam Peningkatan Kualitas Citra Ber-noise Menggunakan Sharpening

## Deskripsi Project

Project akhir Mata Kuliah Visi Komputer yang bertujuan membandingkan dua metode peningkatan kualitas citra ber-noise:

1. Gaussian Blur + Sharpening
2. Median Filter + Sharpening

Perbandingan dilakukan menggunakan parameter evaluasi:

* Peak Signal-to-Noise Ratio (PSNR)
* Mean Squared Error (MSE)

## Metode

### Metode 1

Noisy Image → Gaussian Blur → Sharpening

### Metode 2

Noisy Image → Median Filter → Sharpening

## Software

* MATLAB R2023/R2024
* Image Processing Toolbox

## Dataset

Dataset yang digunakan terdiri dari:

* Barbara
* Fruit Image
* Mandrill

## Cara Menjalankan

1. Buka MATLAB.
2. Buka file `perbandingan_filter.m`.
3. Jalankan script.
4. Program akan menghasilkan:

   * Original Image
   * Noisy Image
   * Gaussian Blur
   * Median Filter
   * Gaussian Blur + Sharpening
   * Median Filter + Sharpening
   * Nilai PSNR
   * Nilai MSE

## Hasil

Hasil eksperimen menunjukkan bahwa metode Gaussian Blur + Sharpening menghasilkan nilai PSNR lebih tinggi dan nilai MSE lebih rendah dibandingkan Median Filter + Sharpening pada sebagian besar citra uji.

## Penulis

Firliany Firdaus (D121231077)
Program Studi Teknik Informatika
Universitas Hasanuddin
