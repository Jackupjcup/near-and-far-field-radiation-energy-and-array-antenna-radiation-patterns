%%

% 定义天线阵列参数
Nx = 10; % X方向天线单元数
Ny = 10; % Y方向天线单元数
d = 0.5; % 天线单元间距（单位：波长）
amplitude = ones(Nx, Ny); % 激励幅度
phase = zeros(Nx, Ny); % 激励相位

f=2.54e9;
c=3e8;
compcommand=1;%电场计算公式选择
% if = 1 dipole_field
% if = 2 dipole_field2

% 生成天线单元的位置
x=d*((1:Nx)-(Nx+1)/2);
y=d*((1:Ny)-(Ny+1)/2);
[x, y] = meshgrid(x, y);
% 

% 定义近场计算平面
z_plane = 0.5; % 计算平面z坐标（单位：波长）
x_range = linspace(-5, 5, 500); % X方向计算网格
y_range = linspace(-5, 5, 500); % Y方向计算网格
[X, Y] = meshgrid(x_range, y_range);


% 叠加所有天线单元的场
E_total = zeros(size(X));

if compcommand==1
    for i = 1:Nx
        for j = 1:Ny
            x0 = x(i, j);
            y0 = y(i, j);
            E = amplitude(i, j) * ideal_field(x0, y0, 0, X, Y, z_plane) * exp(1i * phase(i, j));
            E_total = E_total + E;
        end
    end
elseif compcommand == 2
    for i = 1:Nx
        for j = 1:Ny
            x0 = x(i, j);
            y0 = y(i, j);
            E = amplitude(i, j) * dipole_field(x0, y0, 0, X, Y, z_plane,f,c) * exp(1i * phase(i, j));
            E_total = E_total + E;
        end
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