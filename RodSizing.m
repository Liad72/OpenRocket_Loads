function RodSizing(ShearBendingLoads,AxialLoads)
%% Center Rod Sizing
%% Minimum Center Rod Sizing

% Axial Force (N) at location
P = abs(AxialLoads{AxialLoads.Component == 'Central Rod', ...
    "Running Axial Load (N)"});

% Bending Moment (N m) at location
M = abs(ShearBendingLoads{ShearBendingLoads.Component == 'Central Rod',...
    "Bending Moment (N m)"});

% Material Yield Stress (Pa)
% Aluminum 6061-T6
o = 240E6;

% Polynomial Coefficients

a = (pi*o)/4;
b = 0;
c = -P;
d = -8*M;

poly = [a b c d];

% Solving for Polynomial Roots
% Finds Minimum Diameter for stress at material's yield strength(m)
sol = roots(poly); % m

% Removing Imaginary Numbers
D = sol(sol==real(sol));


% Removing Negative Numbers
D = num2cell(D);
D = cellfun(@(v) v(v >= 0), D, 'UniformOutput', false);
D = cell2mat(D);

% Meters to Inches Conversion
D_i = D * 39.37008;

fprintf("Minimum diameter for an Aluminum 6061-T6 center rod " + ...
    "for a FoS = 1: %.4f cm (%.4f in.)\n",D*100,D_i);


%% Factor of Safety vs Rod Diameter plot

% Diameter interval of 1/8" to 1" , 1/8" steps
dia = 0.125:0.125:1;

% diameter in metric (inch to meters)
dia_m = dia./39.37008;

% Stress in Pascals
S = ((4*P)./(pi.*(dia_m).^2)) + ((32*M)./(pi.*(dia_m).^3));

% Factor of Safety

FS = o./S;

figure(Name="Factor of Safety vs. Rod Diameter")
plot(dia,FS,'Marker','o')
ylabel('Factor of Safety');
xlabel('Diameter (in)');
set(gca,'xtick',0.125:0.125:1)
title('Factor of Safety vs. Rod Diameter')
grid on
end