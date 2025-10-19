function E = dipole_field(x0,y0,z0,x,y,z,f,c)
    lambda=c/f;
    k=2*pi/lambda;
    r = sqrt((x - x0).^2 + (y - y0).^2 + (z-z0).^2);    

    zmat=z.*ones(size(x));    
    % zeromat=zeros(size(x));
    % zvec=[zeromat,zeromat,zmat.*2];
    % pvec=[(x-x0) (y-y0) (zmat-z0)];
  
    % %need improve
    Im=1;
    l=0.5*lambda;
    
    theta=asin(zmat./r);

    E=theta.*1i*60*Im./r.*exp(-1i*k*r).*(cos(k*l.*cos(theta))-cos(k*l))./sin(theta);
end




