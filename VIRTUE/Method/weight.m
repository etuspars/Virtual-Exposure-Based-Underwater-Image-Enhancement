function W = weight( f )

f=im2double(f);

HSV=rgb2hsv(f);

S=HSV(:,:,2);
H=HSV(:,:,1);
W=H.*S+0.00001;