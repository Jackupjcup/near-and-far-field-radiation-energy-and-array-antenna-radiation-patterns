function [PAT,PAT_mag,PAT_dB,PAT_dBnorm]=compute_2D_conformal_PAT(wgts,nelemsw,nelemsx,dx_in,dw_in,radius,f_GHz,fo_GHz,randerror_amp,randerror_phs,u,v,w,uo,vo,wo,EF)

lambda=11.803/f_GHz;
lambdao=11.803/fo_GHz;

k=2*pi/lambda;
ko=2*pi/lambdao;

PAT=zeros(size(u));
phasex_mat=k*u-ko*uo;
phasey_mat=k*v-ko*vo;
phasez_mat=k*w-ko*wo;
randerror=randerror_amp.*exp(1j*randerror_phs*pi()/180);% 随机误差
for ii=1:nelemsw
    dw=(ii-(nelemsw+1)/2)*dw_in;
    dy=radius*sind(dw);
    dz=radius*cosd(dw);
    for jj=1:nelemsx
        dx=(jj-(nelemsx+1)/2)*dx_in;   

        EP=(dx*u+dy*v+dz*w).^EF;
        PAT=PAT+wgts(ii,jj).*randerror(jj,ii)*exp(1j*dx*phasex_mat).*exp(1j*dy*phasey_mat).*exp(1j*dz*phasez_mat).*EP;
    end
end
[PAT_mag,PAT_dB,PAT_dBnorm]=process_matrix(PAT);