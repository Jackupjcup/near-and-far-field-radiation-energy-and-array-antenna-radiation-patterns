function [EP,EP_mag,EP_dB,EP_dBnorm]=compute_1D_EP(theta_deg,EF)

EP=zeros(size(theta_deg));

EP=(cosd(theta_deg).^(EF/2));
[EP_mag,EP_dB,EP_dBnorm]=process_vector(EP);