%%

n=10;%天线个数
r=2;%半径
thetai=2*pi/n;%阵元位置角度
amplitude = 1; % 激励幅度
phase = 0; % 激励相位
f=2.54e9;
c=3e8;
compcommand=2;%电场计算公式选择
% if = 1 , ideal_field
% if = 2 , dipole_field

% 生成天线单元的位置
x=r*cos([1:n].*thetai);
y=r*sin([1:n].*thetai);

% 定义近场计算平面
z_plane = 0.5; % 计算平面z坐标（单位：波长）
x_range = linspace(-5, 5, 1000); % X方向计算网格
y_range = linspace(-5, 5, 1000); % Y方向计算网格
[X, Y] = meshgrid(x_range, y_range);

% 叠加所有天线单元的场
E_total=zeros(size(X));

if compcommand == 1
    for ii = 1:n
        x0=x(ii);
        y0=y(ii);
        E=amplitude*ideal_field(x0,y0,0,X,Y,z_plane)*exp(1i*phase);
        E_total=E_total+E;
    end
elseif compcommand == 2
    for ii = 1:n
        x0=x(ii);
        y0=y(ii);
        E=amplitude*dipole_field(x0,y0,0,X,Y,z_plane,f,c)*exp(1i*phase);
        E_total=E_total+E;
    end
end

% 计算电磁能量密度
W = 0.5 * abs(E_total).^2;
W_dB=10.*log(W);


% 可视化结果
figure;
imagesc(x_range,y_range, W);
colorbar;
title('Near-field Electromagnetic Energy Distribution');
xlabel('X (wavelengths)');
ylabel('Y (wavelengths)');
axis([-6 6 -6 6])
axis equal;




%%