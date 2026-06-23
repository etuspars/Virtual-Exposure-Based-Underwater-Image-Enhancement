
% Giriş: sualtı görüntüsü
img = im2double(imread("C:\Users\yasin\Desktop\underwaterdatasets\UFO-120\input\1 (4).jpg")); % Görüntüyü oku
R = img(:, :, 1);
G = img(:, :, 2);
B = img(:, :, 3);

% Kırmızı kanal telafisi: log tabanlı düzeltme
R_boost = R + 0.25 * (mean(G(:)) - mean(R(:)));

% Yeni renk kanalları (kırmızı güçlendirilmiş)
img_corrected = cat(3, R_boost, G, B);

% Gray World düzeltmesi
avgR = mean(img_corrected(:, :, 1), 'all');
avgG = mean(img_corrected(:, :, 2), 'all');
avgB = mean(img_corrected(:, :, 3), 'all');
avgGray = (avgR + avgG + avgB) / 3;

% Kanal başına gain
gainR = avgGray / avgR;
gainG = avgGray / avgG;
gainB = avgGray / avgB;

% Gain uygulama
img_corrected(:, :, 1) = img_corrected(:, :, 1) * gainR;
img_corrected(:, :, 2) = img_corrected(:, :, 2) * gainG;
img_corrected(:, :, 3) = img_corrected(:, :, 3) * gainB;

% Kırpmak (saturation kontrolü)
img_corrected = min(img_corrected, 1);

% Göster
% figure;
% subplot(1,2,1); imshow(img); title('Orijinal');
% subplot(1,2,2); imshow(img_corrected); title('Geliştirilmiş Color Correction');

n=5;
for k=1

  

    I = img_corrected*255;
    input_img=I;
%     input_img=imresize(I,0.1);

     


    IMAX = max(double(input_img(:)));
    input_img = double(input_img);


I=generate_gamma(input_img,n);

W=zeros(size(I,1),size(I,2),n);
L=zeros(size(I));
H=L;
L1=L;
WL=L;


for t=1:n
    L(:,:,:,t)=imguidedfilter(double(I(:,:,:,t)));
    H(:,:,:,t)=I(:,:,:,t)-L(:,:,:,t);
    L1(:,:,:,t)=onlystretch(uint8(L(:,:,:,t)));
    W(:,:,t)=weight(L1(:,:,:,t));
    WL(:,:,:,t)=W(:,:,t).*L1(:,:,:,t);
end

LL=sum(WL,4)./sum(W,3);
HH=max(H,[],4);


    Output_img=LL+HH/255;


k

end


figure;
subplot(1,2,1); imshow(img_corrected); title('Geliştirilmiş Color Correction');
subplot(1,2,2); imshow(Output_img); title('Sonuç');