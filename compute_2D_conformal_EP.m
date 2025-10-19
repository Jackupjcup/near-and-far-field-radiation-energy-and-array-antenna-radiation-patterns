function [EP,EP_mag,EP_dB,EP_dBnorm]=compute_2D_conformal_EP(nelemsw,nelemsx,dx_in,dw_in,radius,u,v,w,EF)



EP=zeros(size(u));
for ii=1:nelemsw
    dw=(ii-(nelemsw+1)/2)*dw_in;
    dy=radius*sind(dw);
    dz=radius*cosd(dw);
    for jj=1:nelemsx
        dx=(jj-(nelemsx+1)/2)*dx_in;   
        EP=EP+(dx*u+dy*v+dz*w).^EF;
    end
end

[EP_mag,EP_dB,EP_dBnorm]=process_matrix(EP);
