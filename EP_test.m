theta_angle.numpts=721;
theta_angle.min=-90;
theta_angle.max=90;
theta_angle.scan=0;
theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpts);


k=1:6;
delta=180/size(k,2);
w=delta*k;
w=w-delta/2-90;
[wx,wy]=deg2vec(w);
[tx,ty]=deg2vec(theta_angle.vec);
ep=[tx',ty']*[wx',wy']';
sum_ep=zeros(size(ep,1),1);
for ii=1:size(ep,2)
    sum_ep=sum_ep+ep(:,ii);
end
ep=sum_ep;
[ep_mag,ep_dB,ep_norm]=process_vector(ep);

figure,clf
set(gcf,'DefaultLineLinewidth',2.5)
plot(theta_angle.vec,ep_norm,'--','color',[0 0 0]),hold
grid
axis([-90 90 -50 0])
set(gca,'FontSize',16,'Fontweight','bold')
title('Element Pattern')
xlabel('\\theta(degree)'),ylabel('dB')