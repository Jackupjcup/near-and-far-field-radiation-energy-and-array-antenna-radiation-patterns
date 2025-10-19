%%
%2D Pattern Code

array_params.f=3;
array_params.fo=3;
% array_params.nelem.x=8;
% array_params.nelem.y=8;
% array_params.d.x=(1/(1+sind(90)))*(11.803/array_params.fo);
% array_params.d.y=(1/(1+sind(90)))*(11.803/array_params.fo);
array_params.nelem.w=6;
array_params.nelem.x=6;
array_params.nelem.dw=180/array_params.nelem.w;
array_params.radius=2*(11.803/array_params.fo);
array_params.d.x=(1/(1+sind(90)))*(11.803/array_params.fo);

array_params.EF=1;
array_params.flag.gain=0;% 0 = don't compute gain , 1 = compute gain
array_params.flag.wgt=0;% 0=uniform , 1=taylorweighting
array_params.flag.error_rand=0;% 0=ideal(no rand) , 1= random phase
array_params.flag.error_quant=0;% 0=ideal(no quant) , 1=quant
array_params.tilt.option=0;% 0=ideal position(no roll,pitch or yaw)
%1 = roll (rotation about z axis)
%2 = pitch (rotation about x axis)
%3 = yaw (rotation about y axis)
array_params.tilt.angle=30;
array_params.error.rand.amp.onesigma=0.5;%dB
array_params.error.rand.phs.onesigma=6;%degrees
array_params.bits=6;


% theta and Phi angle parameters
theta_angle.numpt=361;
phi_angle.numpt=361;

theta_angle.min=0;
theta_angle.max=90;
phi_angle.min=0;
phi_angle.max=360;
theta_angle.scan=0;
phi_angle.scan=90;

plotcommand.coord=0;
plotcommand.error=0;
plotcommand.EP=0;
plotcommand.AF=0;
plotcommand.PAT=1;
plotcommand.INTGAIN=0;

array_params.dBfloor.EP=-20;
array_params.dBfloor.PAT=-50;

% % computations

if array_params.flag.wgt==0
    array_params.amp_wgts.mat=ones(array_params.nelem.w,array_params.nelem.x);
% else
%     array_params.amp_wgts.vec.x=
end

if array_params.flag.error_rand==0
    array_params.error.rand.amp.mat=ones(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat_dB=10*log(array_params.error.rand.amp.mat);
    array_params.error.rand.phs.mat=zeros(size(array_params.amp_wgts.mat));
elseif array_params.flag.error_rand==1
    array_params.error.rand.amp.mat_dB=array_params.error.rand.amp.onesigma*randn(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat=10.^(array_params.error.rand.amp.mat_dB/10);
    array_params.error.rand.phs.onesigma*randn(size(array_params.amp_wgts.mat));
end

% % meshgrid
theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpt);
phi_angle.vec=linspace(phi_angle.min,phi_angle.max,phi_angle.numpt);
[theta_angle.mat,phi_angle.mat]=meshgrid(theta_angle.vec,phi_angle.vec);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if array_params.tilt.option == 0
    array_params.tilt_mat=[1 0 0;0 1 0;0 0 1];
elseif array_params.tilt.option == 1
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), -sind(angle), 0; 
                             sind(angle),  cosd(angle), 0; 
                             0,           0,           1]; % 绕 z 轴
elseif array_params.tilt.option == 2
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [1, 0, 0; 
                             0, cosd(angle), -sind(angle); 
                             0, sind(angle), cosd(angle)]; % 绕 x 轴
elseif array_params.tilt.option == 3
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), 0, sind(angle); 
                             0, 1, 0; 
                             -sind(angle), 0, cosd(angle)]; % 绕 y 轴
else
    error('Invalid tilt option.');
end


sinspace.umat=sind(theta_angle.mat).*cosd(phi_angle.mat);
sinspace.vmat=sind(theta_angle.mat).*sind(phi_angle.mat);
sinspace.wmat=sqrt(abs(1-(sinspace.umat.^2)-(sinspace.vmat.^2)));
sinspace.uo=sind(theta_angle.scan)*cosd(phi_angle.scan);
sinspace.vo=sind(theta_angle.scan)*sind(phi_angle.scan);
sinspace.wo=sqrt(1-(sinspace.uo.^2)-(sinspace.vo.^2));

sinspace.uvwmat=[sinspace.umat(:).';sinspace.vmat(:).';sinspace.wmat(:).'];
sinspace.uvwmatnew=array_params.tilt_mat*sinspace.uvwmat;
sinspace.umatnew=reshape(sinspace.uvwmatnew(1,:),size(sinspace.umat));
sinspace.vmatnew=reshape(sinspace.uvwmatnew(2,:),size(sinspace.vmat));
sinspace.wmatnew=reshape(sinspace.uvwmatnew(3,:),size(sinspace.wmat));

if plotcommand.coord == 0
    plotxy.x=sinspace.umatnew;
    plotxy.y=sinspace.vmatnew;
    plotxy.xtxt='u';
    plotxy.ytxt='v';
    plotxy.xtick.min=-1;
    plotxy.xtick.max=1;
    plotxy.ytick.min=-1;
    plotxy.ytick.max=1;
    plotxy.tick.delta=.25;
% elseif plotcommand.coord == 1
%     radacoord.thetaAZmat=atan2(sinspace.umat,sinspace.wmat)*180/pi;
%     radacoord.thetaELmat=asind(sinspace.vmat);
%     plotxy.x=radacoord.thetaAZmat;
%     plotxy.y=radacoord.thetaELmat;
%     ......
end

array.size=size(theta_angle.mat);
array.EP=zeros(array.size);
array.AF=zeros(array.size);
array.PAT=zeros(array.size);



% compute AF1
if array_params.flag.error_quant == 0
    [array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_2D_conformal_AF(array_params.amp_wgts.mat,array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.wmat,sinspace.uo,sinspace.vo,sinspace.wo);
% elseif array_params.flag.error_quant == 1

end


% compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_2D_conformal_EP(array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,sinspace.umat,sinspace.vmat,sinspace.wmat,array_params.EF);

% compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_2D_conformal_PAT(array_params.amp_wgts.mat,array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.wmat,sinspace.uo,sinspace.vo,sinspace.wo,array_params.EF);


% % compute Gain
% % if array_params.flag.gain == 1
% 
% 
% % % Plotting
% 
% if plotcommand.error == 1
%     h=figure;clf
%     set(gcf,'DefaultLineLineWidth',1.5)
%     imagesc(array_params.error.rand.amp.mat_dB)
%     shading interp
%     set(gca,'FontSize',14,'FontWeight','bold')
%     title('Random Amplitude Error(dB)')
%     xlabel('Elements in x'),ylabel('Elements in y')
%     view(2)
%     colorbar
%     caxis([-2 2])
%     set(gca,'FontSize',14,'FontWeight','bold')
%     set(gcf,'color','white');
% 
%     h=figure;clf
%     binvector=[-2:.1:2];
%     set(gcf,'DefaultLineLineWidth',1.5)
%     hist(array_params.error.rand.amp.mat_dB(:),binvector);
%     set(gca,'FontSize',14,'FontWeight','bold')
%     title('Amplitude Error Distribution')
%     xlabel('Amplitude Error Bins (dB)')
%     axis tight
%     set(gca,'XTick',[-2:0.5:2])
%     set(gcf,'color','white');
% end
% 
if plotcommand.EP == 1
    plotEP=array.EP_dBnorm;
    plotEP(array.EP_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;

    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,array.EP_dBnorm)
    shading interp
    colorbar
    caxis([array_params.dBfloor.EP 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)

    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotEP)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end


if plotcommand.AF == 1
    plotAF=array.AF_dBnorm;
    plotAF(array.AF_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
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
end

if plotcommand.PAT == 1
    plotPAT=array.PAT_dBnorm;
    plotPAT(array.PAT_dBnorm<=array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp    
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end



