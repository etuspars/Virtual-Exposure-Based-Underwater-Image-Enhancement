function corrected_image = gamma_correction(image, gamma)
    % 将图像转换为 double 类型
    image = double(image);
    
    % 对图像进行伽马校正
    corrected_image = 255 * (image / 255) .^ gamma;
    
    % 将校正后的像素值限制在 [0, 255] 范围内
    corrected_image = uint8(corrected_image);
end