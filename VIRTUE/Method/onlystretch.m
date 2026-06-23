function I_final = onlystretch(I)

I = im2double(I);
% I1 = rgb2hsi(I);
% 
% I2=hsi2rgb(I1);

for i=1:3
%     I_rs(:,:,i)=adapthisteq(double(I(:,:,i)),'NumTiles',[2 2],'ClipLimit',0.002);
    I_rs(:,:,i)=strech(double(I(:,:,i)));
end

I3=rgb2hsv(I_rs);
I_chs(:,:,1) = I3(:,:,1);
I_chs(:,:,2) = I3(:,:,2);


for i=3
    % I_chs(:,:,i)=adapthisteq(I3(:,:,i),'NumTiles',[2 2],'ClipLimit',0.0005);
    I_chs(:,:,i)=adapthisteq(I3(:,:,i),'NumTiles',[2 2],'ClipLimit',0.002);
end
I_final= (hsv2rgb(I_chs));


% figure;
% subplot(131);imshow(I);title('Raw');
% subplot(132);imshow(I2);title('After WDF'); 
% subplot(133);imshow(I_final);title('After CHS');