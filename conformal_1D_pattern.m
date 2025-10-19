array_params.f=10;
array_params.fo=10;
array_params.nelem=6;
%array_params.d=0.5*(11.803/array_params.fo);
array_params.EF=1;
array_params.wgtflag=0;

theta_angle.numpts=721;
theta_angle.min=-90;
theta_angle.max=90;
theta_angle.scan=0;

% 阵元模型
array_params.degree_range=180;%deg
array_params.detla_w=array_params.degree_range/(array_params.nelem);
array_params.radius=3*(11.803/array_params.fo);% RRRR

% plot command
plotcommand.EP=0;
plotcommand.AF=0;
plotcommand.PAT=1;
plotcommand.ALL=0;

% compute patterns

if array_params.wgtflag == 0
    array_params.amp_wgts=ones(array_params.nelem,1);
end

theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpts);

array.size=size(theta_angle.vec);
array.EP=zeros(size(array.size));
array.AF=zeros(size(array.size));
array.PAT=zeros(size(array.size));

% % compute patterns
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=conformal_PAT_1D(array_params.amp_wgts,array_params.nelem,array_params.detla_w,theta_angle.vec,array_params.radius,array_params.f,array_params.fo,theta_angle.scan);

% % plotting

if plotcommand.PAT == 1
    figure,clf
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.PAT_dBnorm,'color',[0 0 1]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Conformal ',num2str(array_params.nelem),' Element Array Pattern'])
    xlabel('\\theta(degree)'),ylabel('dB')
end


















