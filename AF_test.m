%
array_params.f=3;
array_params.fo=3;
% theta and Phi angle parameters
theta_angle.numpt=361;
phi_angle.numpt=361;

theta_angle.min=0;
theta_angle.max=90;
phi_angle.min=0;
phi_angle.max=360;
theta_angle.scan=0;
phi_angle.scan=90;

array_params.dBfloor.EP=-20;
array_params.dBfloor.PAT=-50;

theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpt);
phi_angle.vec=linspace(phi_angle.min,phi_angle.max,phi_angle.numpt);
[theta_angle.mat,phi_angle.mat]=meshgrid(theta_angle.vec,phi_angle.vec);


% Model Array
radius=2*(11.803/array_params.fo);
d_w=60;
d_x=(1/(1+sind(90)))*(11.803/array_params.fo);
n_theta=180/d_w;
n_x=5;

% AF\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
lambda=(11.803/array_params.fo);
k=2*pi/lambda;
AF=zeros(size(theta_angle.mat));
u=sind(theta_angle.mat)*cosd(phi_angle.mat);
v=sind(theta_angle.mat)*sind(phi_angle.mat);
w=cosd(theta_angle.mat);
uo=sind(theta_angle.scan)*cosd(phi_angle.scan);
vo=sind(theta_angle.scan)*sind(phi_angle.scan);
wo=cosd(theta_angle.scan);


for ii=1:n_theta
    thetam=(ii-(n_theta+1)/2)*d_w;
    for jj=1:n_x
        xn=(jj-(n_x+1)/2)*d_x;
        yn=sind(thetam)*radius;
        zn=cosd(thetam)*radius;
        AF=AF+exp(1j*k*(u.*xn+v.*yn+w.*zn-uo.*xn-vo.*yn-wo.*zn));
    end
end
[AF_mag,AF_dB,AF_dBnorm]=process_matrix(AF);

% PLOT
    plotxy.x=sinspace.umatnew;
    plotxy.y=sinspace.vmatnew;
    plotxy.xtxt='u';
    plotxy.ytxt='v';
    plotxy.xtick.min=-1;
    plotxy.xtick.max=1;
    plotxy.ytick.min=-1;
    plotxy.ytick.max=1;
    plotxy.tick.delta=.25;

plotAF=AF_dBnorm;
    plotAF(AF_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')