function I=generate_gamma(input_img,n)



IMAX = max(double(input_img(:)));
input_img = double(input_img);
I(:,:,:,1)=input_img;
for k=1:n-1    
    I(:,:,:,k+1) = IMAX*power(input_img/IMAX,1-0.1*k);
end