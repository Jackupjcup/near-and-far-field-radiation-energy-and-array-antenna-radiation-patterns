function [x,y,z]=deg2sinspace(theta,phi)
x=sind(theta)*cosd(phi);
y=sind(theta)*sind(phi);
z=cosd(theta);