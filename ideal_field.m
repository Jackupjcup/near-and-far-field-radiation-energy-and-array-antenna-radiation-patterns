function E = ideal_field(x0, y0, z0, x, y, z)
    r = sqrt((x - x0).^2 + (y - y0).^2 + z.^2);
    E = exp(-1i * 2 * pi * r) ./ r; % 简化的理想偶极子场
end