array_params.f=10;
array_params.fo=10;
array_params.nelem=8;
array_params.d=0.5*(11.803/array_params.fo);
array_params.EF=1.5;
array_params.wgtflag=0;

theta_angle.numpts=721;
theta_angle.min=-90;
theta_angle.max=90;
theta_angle.scan=0;

plotcommand.EP=1;
plotcommand.AF=0;
plotcommand.PAT=0;
plotcommand.ALL=0;

% compute patterns

if array_params.wgtflag == 0
    array_params.amp_wgts=ones(array_params.nelem,1);
end

theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpts);
theta_angle.uvec=sind(theta_angle.vec);
theta_angle.uo=sind(theta_angle.scan);

array.size=size(theta_angle.vec);
array.EP=zeros(size(array.size));
array.AF=zeros(size(array.size));
array.PAT=zeros(size(array.size));

% % compute patterns

%compute AF
[array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_1D_AF(array_params.amp_wgts,array_params.nelem,array_params.d,array_params.f,array_params.fo,theta_angle.uvec,theta_angle.uo);

%compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_1D_EP(theta_angle.vec,array_params.EF);

%compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_1D_PAT(array.EP,array.AF);


% % plotting

if plotcommand.EP == 1
    figure,clf
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.EP_dBnorm,'--','color',[0 0 0]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title('Element Pattern')
    xlabel('\\theta(degree)'),ylabel('dB')
end

if plotcommand.AF == 1
    figure,clf
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.AF_dBnorm,'color',[0.7  0.7 0])
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Linear ',num2str(array_params.nelem),' Element Array Factor'])
    xlabel('\\theta(degree)'),ylabel('dB')
end

if plotcommand.PAT == 1
    figure,clf
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.PAT_dBnorm+array.EP_dBnorm,'color',[0 0 1]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Linear ',num2str(array_params.nelem),' Element Array Pattern'])
    xlabel('\\theta(degree)'),ylabel('dB')
end











































