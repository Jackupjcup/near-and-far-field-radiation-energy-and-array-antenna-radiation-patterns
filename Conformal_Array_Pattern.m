c=11.81;
deg2rad=pi/180;
alpha=90;
alpharad=alpha*deg2rad;
f=10;
lambda=c/f;
k=2*pi/lambda;
theta=-90:.1:90;
thetao=0;
thetarad=theta*deg2rad;

u=sin(thetarad);w=cos(thetarad);
uo=sin(thetao*deg2rad);wo=cos(thetao*deg2rad);

rvec=[u;w];
R=11.46*lambda;
N=8;
% d=1.5*lambda;
alphai=-0.5*alpharad+([1:N]-1)*alpharad/(N-1);
xi=R*sin(alphai);
zi=R*cos(alphai);
denom=sqrt(xi.^2+zi.^2);
nveci=[xi./denom;zi./denom];
EF=1.5;


elempat=(nveci.'*rvec).^(0.5*EF);
cosang=acos((nveci.'*rvec))/deg2rad;
indx=find(cosang>90);
elempat(indx)=0;
phase=k*(xi'*(u-uo)+zi'*(w-wo));
Pat=sum(elempat.*exp(1i*phase));
[Pat_mat,Pat_dB,Pat_dBnorm]=process_vector(Pat);

% % Plot
figure(1),clf
set(gcf,'DefaultLineLineWidth',2.5)
plot(theta,Pat_dBnorm,'-','color',[0 0 1])
grid 
axis([-90 90 -50 0])
set(gca,'FontSize',16,'FontWeight','bold')
set(gca,'XTick',[-90:15:90])
title(['Conformal Array Pattern'])
xlabel('\theta (degree)')
ylabel('dB')
