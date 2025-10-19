function[AF,AF_mag,AF_dB,AF_dBnorm]=compute_loop_2D_AF(wgts,radius,num,f_GHz,fo_GHz,randerror_amp,randerror_phs,u,v,uo,vo)

lambda=11.803/f_GHz;
lambdao=11.803/fo_GHz;

k=2*pi/lambda;
ko=2*pi/lambdao;

AF=zeros(size(u));
phasex_mat=k*u-ko*uo;
phasey_mat=k*v-ko*vo;
randerror=randerror_amp.*exp(1j*randerror_phs*pi()/180);

delta_deg=2*pi/num;
for ii =1:num
    dx=radius*cos(ii*delta_deg);
    dy=radius*sin(ii*delta_deg);
    AF=AF+wgts(ii).*randerror(ii)*exp(1j*dx*phasex_mat).*exp(1j*dy*phasey_mat);
end
[AF_mag,AF_dB,AF_dBnorm]=process_matrix(AF);