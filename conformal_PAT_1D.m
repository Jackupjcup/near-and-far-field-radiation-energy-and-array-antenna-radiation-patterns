function [PAT,PAT_mag,PAT_dB,PAT_dBnorm]=conformal_PAT_1D(wgts,nelems,delta_w,theta_deg,radius,f_GHz,fo_GHz,scan)
lambda=11.803/f_GHz;
lambdao=11.803/fo_GHz;

k=2*pi/lambda;
ko=2*pi/lambdao;

[t_xv,t_yv]=deg2vec(theta_deg);

PAT=zeros(1,length(theta_deg));
for ii=1:nelems
    % real_degree=delta_w*ii-delta_w/2-90;
    % [w_xv,w_yv]=deg2vec(real_degree);
    % ep=[t_xv',t_yv']*[w_xv',w_yv']';
    % PAT=PAT+wgts(ii)*(ep)*exp(1j*radius*(k*cosd(real_degree)+k*sind(real_degree)-ko*cosd(scan)-ko*sind(scan)));
    degree=(ii-(nelems+1)/2)*delta_w;
    [w_xv,w_yv]=deg2vec(degree);
    ep=[t_xv',t_yv']*[w_xv',w_yv']';
    PAT=PAT+wgts(ii)*(ep)*exp(1j*radius*(k*cosd(degree)+k*sind(degree)-ko*cosd(scan)-ko*sind(scan)));
end

[PAT_mag,PAT_dB,PAT_dBnorm]=process_vector(PAT);