clc
clear
%% OpenRocket Rocket Loads Calculations MATLAB Script
%% Script Description
% Grabs data from OpenRocket simulations to find the aerodynamic forces
% acting on the body. Utilizing this, along side with data on each of the
% components, such as mass, CG and CP locations, the script finds and plots
% the axial, shear and bending moment loads at a certain points of 
% interest during free flight.
%
% *Assumptions:*
%
% * Treats forces as acting on points, i.e. center of gravity (CG) for
% inertial loads or center of pressure (CP) for aerodynamic loads.
% * Rocket is treated as a free-free beam to find shear and bending loads.

%% Script Requirements
% Currently requires four data imports from OpenRocket.
%%
% *Set OpenRocket units set to base metric unts* 
% 
% <<Units.PNG>>
% 
% 1. *"ORSimu" is a Simulation .csv Export using base metric units with
% additional expressions "Dynamic Pressure" and "Q * AoA" included.* 
% 
%%
% 
% <<Expression1.PNG>>
% 
%%
% 
% <<Expression2.PNG>>
% 
%
% <<SimuExport.PNG>>
% 
%
% 2. *"ORCompAoA is a Component Analysis .csv Export of Variables "CP", "C_Na",
% "Total C_D" with body components selected. X axis is configured to
% "Angle of Attack" with Minimum set to "0.00" , Maximum set to "3.14",
% and Step size set to "0.01" rad.*
%
% 
% <<CompM.PNG>>
% 
%
% 3. *"ORCompM is a Component Analysis .csv Export of Variables "CP", "C_Na",
% "Total C_D" with body components selected. X axis is configured to
% "Mach Number" with Minimum set to "0.00", Maximum set to "3.000",
% and Step size set to "0.001".*
%
% 
% <<CompAoA.PNG>>
% 
%
% 4. *"ORComp" is a spreadsheet copying "Component", "Aggregate Mass (kg),
% "Aggregate CG Location (m)" columns from the Stability tab in the 
% Component Analysis Window.*
% Exclude "Total Rocket" row
%
% <<Comp.PNG>>
%
% 
% <<CompExcel.PNG>>
% 
%% Data Imports
ORSimu = readtable("ORSimu_K1103.csv", ...
    VariableNamingRule="preserve");
ORCompAoA = readtable("ORCompAoA_K1103.csv", ...
    VariableNamingRule="preserve");
ORCompM = readtable("ORCompM_K1103.csv", ...
    VariableNamingRule="preserve");
ORComp = readtable("ORComp_K1103.xlsx", ...
    VariableNamingRule="preserve");

%% Removing NaN rows from Simulation Data

ORSimu = rmmissing(ORSimu);

%% Rocket Image from OpenRocket
%
% <<TestRocket.png>>
%
%% Rocket Parameters User Input
% Script currently requires the below variables to be manually inputed in
% order to function.

% Length of rocket (m)
L_rocket = 1.17;

% Length of Motor (m)
L_motor = 0.401;

% Motor Name
Name_motor = "K1103X";

%% Call Function to find Angular Acceleration through Pitch Rate
R = FindAngularAcceleration(ORSimu);

%% Loadings at Maximum Parameter Value
% Finds Maximum Parameter value and corresponding row index in ORSimu
% table. Then finds Mach # and Angle of Attack at that corresponding time.

% Parameter: Dynamic Pressure x Angle of Attack (Q * AoA (Pa))
% [Maxvalue, Maxvalueindex] = maxk(ORSimu.("Q * AoA (Pa)"),1);

simusz = size(ORSimu);
for i = 1:simusz(1,1)
Maxvalueindex = i;

% Mach # at max parameter value

M_maxvalue = ORSimu.("Mach number (​)")(Maxvalueindex);

% Mach Numbers in ORCompM table go from 0 to 3.00 in steps of 0.001.
% To find the row index for a mach number then, index = (Mach# * 1000) + 1

M_index = int16((M_maxvalue * 1000) + 1);

% Angle of Attack at max parameter value
AoA_value = ORSimu.("Angle of attack (rad)")(Maxvalueindex);

% Angle of Attack (rad) in ORCompAoA table go from 0 to 3.14 in steps
% of 0.01. To find the row index for an angle of attack then, index = 
% (AoA * 100) + 1

AoA_valuerounded = round(AoA_value,2);
AoA_index = int16((AoA_valuerounded * 100) + 1);


% Dynamic Pressure at max parameter value (Pa)
Q_maxvalue = ORSimu.("Dynamic Pressure (Pa)")(Maxvalueindex);

%% Body Aerodynamic Forces
%%
% 
% <<Aerodynamic_Forces.PNG>>
%  
% Image from "Development of an Open Source model rocket simulation
% software" by Sampo Niskanen, pg 15.

%%
% *Body Normal Forces (N)* 
% 
% $$N = C_{N\alpha} * \alpha * q * A_{ref}$$
% 
% Where:
%
% $C_{N\alpha}$  = Coefficient of normal force per angle of attack
% (\frac{1}{rad})
%
% $\alpha$  = Angle of attack (rad)
%
% $q$  = Dynamic pressure (Pa)
%
% $A_{ref}$  = Rocket reference area (m)
%

C1 = Q_maxvalue * ORSimu.("Reference area (m²)")(Maxvalueindex) *...
    AoA_value;

Nosecone_N = ORCompAoA.("CNα (Nose Cone) (​)")(AoA_index) * C1;
GantrySection_N = ORCompAoA.("CNα (Gantry Section) (​)")(AoA_index) * C1;
MotorSection_N = ORCompAoA.("CNα (Motor Section) (​)")(AoA_index) * C1;
Fins_N = ORCompAoA.("CNα (Trapezoidal Fin Set) (​)")(AoA_index) * C1;

%% 
% *Body Axial Drag Forces (N)*
% 
% $$D_A = C_D * q * A_{ref} * \cos{\alpha}$$
% 
% Where:
%
% $C_D$  = Coefficient of drag ()
%
% $\alpha$  = Angle of attack (rad)
%
% $q$  = Dynamic pressure (Pa)
%
% $A_{ref}$  = Rocket reference area (m)
%

C2 = Q_maxvalue * ORSimu.("Reference area (m²)")(Maxvalueindex) *...
    cos(AoA_value);

Nosecone_D = ORCompM.("Total CD (Nose Cone) (​)")(M_index) * C2;
GantrySection_D = ORCompM.("Total CD (Gantry Section) (​)")(M_index) * C2;
MotorSection_D = ORCompM.("Total CD (Motor Section) (​)")(M_index) * C2;
Fins_D = ORCompM.("Total CD (Trapezoidal Fin Set) (​)")(M_index) * C2;

%%
% Make sure to include all rocket body sections when adapting the code for 
% another rocket.
%% Body Components Center of Pressures
% Measured from rocket tip (m) in OpenRocket

% Changes with Angle of Attack in OpenRocket
Nosecone_CP = ORCompAoA.("CP (Nose Cone) (m)")(AoA_index);

% Changes with Mach # in OpenRocket
Fins_CP = ORCompM.("CP (Trapezoidal Fin Set) (m)")(M_index);



% Cylindrical Body Components have a Center of Pressures in the same
% location as their Center of Gravities

%% Basic Info Table

% Table Creation
BasicInfo = table(ORComp{:,"Component"},ORComp{:,"Aggregate Mass (kg)"},...
    ORComp{:,"Aggregate CG Loactaion (m)"}, ...
    VariableNames = ["Component" "Mass (kg)" "Force Application (m)"]);
% First column are all the components of the rocket, second cloumn are the
% aggregate masses of each component. Third column are the center of
% gravities of each component, these are the locations where inertial
% loads will act.


% Adding Center of Pressure of Nosecone and Fins to table as seperate
% components. Then adding rocket tip and bottom locations.

tabledataaddtion = {'Rocket Tip' 0 0; 'Nosecone CP' 0 Nosecone_CP;...
    'Fins CP' 0 Fins_CP; 'Rocket Bottom' 0 L_rocket};

BasicInfo(end+1,:) = tabledataaddtion(1,:);
BasicInfo(end+1,:) = tabledataaddtion(2,:);
BasicInfo(end+1,:) = tabledataaddtion(3,:);
BasicInfo(end+1,:) = tabledataaddtion(4,:);


% Change measuring from rocket tip to measuring from rocket bottom
BasicInfo{:,"Force Application (m)"} = L_rocket - BasicInfo{:,"Force Application (m)"};

% Correcting Motor CG using change in overall rocket CG from t = 0
% to t = max parameter value time
CGchange = ORSimu.("CG location (m)")(1) - ...
    ORSimu.("CG location (m)")(Maxvalueindex);

% Correcting Motor CG
BasicInfo{BasicInfo.Component == Name_motor,"Force Application (m)"} = ...
    BasicInfo{BasicInfo.Component == Name_motor,"Force Application (m)"} - CGchange;

% Correcting Motor Mass
BasicInfo{BasicInfo.Component == Name_motor,"Mass (kg)"} = ...
    ORSimu.("Motor mass (kg)")(Maxvalueindex);

% Sorting Force Application column from least to greatest
% (Rocket Bottom to Rocket Tip)
BasicInfo = sortrows(BasicInfo,"Force Application (m)","ascend");

%% Basic Info Table Print

% disp('Basic Info Table')
% disp(BasicInfo)

%% Axial Loads Table Setup

% Grabbing Basic Info Table Size
sz_T = size(BasicInfo);

% Adding four extra columns to column size #
sz_T(1,2) = sz_T(1,2) + 5;

% Axial Table Column Names
axialload_columnNames = [BasicInfo.Properties.VariableNames{1} ...
    BasicInfo.Properties.VariableNames{2} BasicInfo.Properties.VariableNames{3}...
    "Axial Inertial Load (N)" "Axial Air Load (N)" "Thrust (N)"...
    "Combined Load" "Running Axial Load (N)"];

% Axial Table Creation
AxialLoads = table(Size=sz_T,VariableTypes=["string" "double" "double"...
    "double" "double" "double" "double" "double"] ...
    ,VariableNames=axialload_columnNames);

% Inserting table Basic Info into AxialLoad
AxialLoads(:,1:3) = BasicInfo(:,1:3);

% Adding an extra row for Thrust Force Application. Assumed to be acting 
% on forward end of motor / aft end of a motor bulkhead.

AxialLoadsaddition = {"Motor Thrust" 0 L_motor 0 0 0 0 0};

AxialLoads(end + 1,:) = AxialLoadsaddition;

% Inserting Calculated Axial Aerodynamic Forces
AxialLoads{AxialLoads.Component == 'Nosecone CP',"Axial Air Load (N)"} ...
    = Nosecone_D;

AxialLoads{AxialLoads.Component == 'Fins CP',"Axial Air Load (N)"} ...
    = Fins_D;

AxialLoads{AxialLoads.Component == 'Gantry Section',"Axial Air Load (N)"...
    } = GantrySection_D;

AxialLoads{AxialLoads.Component == 'Motor Section',"Axial Air Load (N)"...
    } = MotorSection_D;

% Sorting Force Appliction column from least to greatest
% (Rocket Bottom to Rocket Tip)
AxialLoads = sortrows(AxialLoads,"Force Application (m)","ascend");

%% Axial Loads Table Calculations
%%
% *Calculating Axial Inertial Load* 
%
% Axial Acceleration
%
% $$a_x = \frac{(T - \Sigma F_{x,aero})}{m_{rocket}}$$
%
% Where:
%
% $T$ = Thrust at time t = max parameter value (N)
%
% $\Sigma F_{x,aero}$  = Sum of all axial aerodynamic forces (N)
%
% $m_{rocket}$  = Total rocket mass at time t = max parameter value (kg)
%


a_x = ((ORSimu.("Thrust (N)")(Maxvalueindex)) - ...
    sum(AxialLoads.("Axial Air Load (N)"))) / ...
    ORSimu.("Mass (kg)")(Maxvalueindex);

AxialLoads{:,"Axial Inertial Load (N)"} = AxialLoads{:,"Mass (kg)"} * a_x;

% Inserting Thrust at max value into Motor Thrust Component Row
AxialLoads{AxialLoads.Component == "Motor Thrust","Thrust (N)"} = ...
    ORSimu.("Thrust (N)")(Maxvalueindex);
%%
% *Calculating Combined Axial Load* 
%
% Adds the forces acting in the same location
%
% Axial aerodynamic and inertial forces act in the same direction, while
% thrust acts in the opposite direction.
%
% $$F_{x,combined} = F_{x,aero} + F_{x,inertial} - T$$
% 

AxialLoads{:,"Combined Load"} = ...
    AxialLoads{:,"Axial Air Load (N)"} + ...
    AxialLoads{:,"Axial Inertial Load (N)"} - AxialLoads{:,"Thrust (N)"};
%%
% *Calculating Running Axial Load* 
%
% Sums all the combined forces up to a station in the rocket
%
for k=2:size(AxialLoads,1)
    AxialLoads.("Running Axial Load (N)")(k) = ...
        AxialLoads.("Running Axial Load (N)")(k-1) + ...
        AxialLoads.("Combined Load")(k);
end

%% Axial Loads Table Print

% disp('Axial Loads Table')
% disp(AxialLoads(:,["Component" "Mass (kg)" "Force Application (m)" ...
%     "Axial Inertial Load (N)" "Axial Air Load (N)"]))
% disp('Continued...')
% disp(AxialLoads(:,["Component" "Thrust (N)" "Combined Load" ...
%     "Running Axial Load (N)"]))

%% Shear and Bending Loads Table Setup

% Shear Bending Table Column Names
shearbendingloads_columnNames = [BasicInfo.Properties.VariableNames{1}...
    BasicInfo.Properties.VariableNames{2} BasicInfo.Properties.VariableNames{3}...
    "Normal Inertial Load (N)" "Rotational Inertial Load (N)"...
    "Normal Air Load (N)" "Combined Load" "Total Shear Load (N)" ...
    "Bending Moment (N m)"];

% Shear Bending Table Creation
ShearBendingLoads = table(Size=[sz_T(1),9],...
    VariableTypes= ["string" "double" "double" "double" "double" ...
    "double" "double" "double" "double" ],...
    VariableNames=shearbendingloads_columnNames);

% Inserting table T into ShearBendingLoads
ShearBendingLoads(:,1:3) = BasicInfo(:,1:3);

% Inserting Calculated Normal Air Loads
ShearBendingLoads{ShearBendingLoads.Component == 'Nosecone CP',...
    "Normal Air Load (N)"} = Nosecone_N;

ShearBendingLoads{ShearBendingLoads.Component == 'Fins CP',...
    "Normal Air Load (N)"} = Fins_N;

ShearBendingLoads{ShearBendingLoads.Component == 'Gantry Section',...
    "Normal Air Load (N)"} = GantrySection_N;

ShearBendingLoads{ShearBendingLoads.Component == 'Motor Section',...
    "Normal Air Load (N)"} = MotorSection_N;

%% Shear Bending Loads Calculations
%%
% *Calculating Normal Inertial Loads* 
%% 
% Lateral Acceleration:
%
% $$a_y = \frac{\Sigma F_{y,aero}}{m_{rocket}}$$
%
% Where:
%
% $\Sigma F_{y,aero}$  = Sum of all normal aerodynamic forces (N)
%
% $m_{rocket}$  = Total rocket mass at time t = max parameter value (kg)
%

a_y = sum(ShearBendingLoads.("Normal Air Load (N)")) / ...
    ORSimu.("Mass (kg)")(Maxvalueindex);
%%
% $$F_{y,inertial} = a_y*m_i$$
%
ShearBendingLoads{:,"Normal Inertial Load (N)"} = ...
    ShearBendingLoads{:,"Mass (kg)"} * a_y;
%%
% *Calculating Rotational Inertial Load* 
%
% Rotational Pitch Accelertaion (Finding derivative of pitch rate data 
% using 2-Point Central Difference)
%
% $$f'(i) = \frac{f(i+1) - f(i-1)}{2*h}$$
%



% R = (ORSimu.("Pitch rate (rad/s)")(Maxvalueindex + 1) -...
%     ORSimu.("Pitch rate (rad/s)")(Maxvalueindex)) / ...
%     (ORSimu.("# Time (s)")(Maxvalueindex + 1) - ... 
%     ORSimu.("# Time (s)")(Maxvalueindex));

%%
% Rocket CG Loaction Measured from bottom of rocket
Rocket_CG = L_rocket - ORSimu.("CG location (m)")(Maxvalueindex);
%%
% Rotational Inertial Force:
%
% $$F_R = R * m_i * (x_{CG} - x_i)$$ 
%
% Where:
%
% R = Angular Acceleration ($\frac{rad}{s^2}$)
%
% $m_i$  = Item mass (kg)
%
% $x_{CG}$  = Rocket CG measured from rocket bottom (m)
%
% $x_i$  = Item mass position measured from rocket bottom (m)

ShearBendingLoads{:,"Rotational Inertial Load (N)"} = ...
    (Rocket_CG - ...
    ShearBendingLoads{:,"Force Application (m)"}) ...
    .* ShearBendingLoads{:,"Mass (kg)"} * R(i);



%%
% *Calculating Combined Loads* 
%
% Adds the forces acting in the same location
% 
% $$F_{y,combined} = F_{y,aero} - F_{y,inertial} - F_R$$
% 
% Ineritial forces oppose aerodynamic forces, while rotaional inertial 
% forces direction depend on the location and direction of angular
% acceleration

ShearBendingLoads{:,"Combined Load"} = ShearBendingLoads...
    {:,"Normal Air Load (N)"} - ShearBendingLoads...
    {:,"Normal Inertial Load (N)"} - ShearBendingLoads...
    {:,"Rotational Inertial Load (N)"};

u = zeros(17,1);
v = ShearBendingLoads{:,"Combined Load"};
% feather(u,v,'r')
%%
% *Calculating Total Shear* 
%
% Sums all the normal forces up to a station in the rocket

for j=2:size(ShearBendingLoads,1)
    ShearBendingLoads.("Total Shear Load (N)")(j) = ...
        ShearBendingLoads.("Total Shear Load (N)")(j-1) + ...
        ShearBendingLoads.("Combined Load")(j);
end
%%
% *Calculating Bending Moment* 
% 
% Finds the bending moment at each by taking the area under the shear 
% loads plot using MATLAB function cumtrapz

C_m = ORSimu.("Pitch moment coefficient (​)")(Maxvalueindex);
C_N = ORSimu.("Normal force coefficient (​)")(Maxvalueindex);

M_CG = ORSimu.("Pitch moment coefficient (​)")(Maxvalueindex) *...
    ORSimu.("Dynamic Pressure (Pa)")(Maxvalueindex) * ...
    ORSimu.("Reference length (m)")(Maxvalueindex) * ...
    ORSimu.("Reference area (m²)")(Maxvalueindex);

X_CP = ORSimu.("CP location (m)")(Maxvalueindex);
X_CG = ORSimu.("CG location (m)")(Maxvalueindex);

N_AC = ORSimu.("Normal force coefficient (​)")(Maxvalueindex) * ...
    ORSimu.("Dynamic Pressure (Pa)")(Maxvalueindex) * ...
    ORSimu.("Reference area (m²)")(Maxvalueindex);

X = (M_CG * (1.35 - X_CG)) / N_AC;

ShearBendingLoads{:,"Bending Moment (N m)"} = ...
cumtrapz(ShearBendingLoads{:,"Force Application (m)"}, ...
ShearBendingLoads{:,"Total Shear Load (N)"});




%% Shear & Bending Moments Loads Table Print 

% disp('Shear & Bending Moments Loads Table')
% disp(ShearBendingLoads(:,["Component" "Mass (kg)" ...
%     "Force Application (m)" "Normal Inertial Load (N)"]))
% disp('Continued...')
% disp(ShearBendingLoads(:,["Component" "Rotational Inertial Load (N)" ...
%     "Normal Air Load (N)" "Combined Load"]))
% disp('Continued...')
% disp(ShearBendingLoads(:,["Component" "Total Shear Load (N)" ...
%     "Bending Moment (N m)"]))

%% Plotting
% Plots for Axial, Shear, and Bending Loads. 

% % Axial Loads 
% figure(Name="Axial Load Diagram")
% stairs(AxialLoads,"Force Application (m)","Running Axial Load (N)",...
%     "LineWidth",1,"Marker",'*',"Color",'k')
% xlabel('Distance from Rocket Bottom (m)')
% title('Axial Loads')
% grid on
% 
% % Shear Loads
% figure(Name="Shear Diagram")
% stairs(ShearBendingLoads,"Force Application (m)","Total Shear Load (N)",...
%     "LineWidth",1,"Marker","*","Color",'r')
% xlabel('Distance from Rocket Bottom (m)')
% title('Shear Loads')
% grid on
% 
% % Bending Moments
% figure(Name="Bending Moment Diagram")
% plot(ShearBendingLoads,"Force Application (m)","Bending Moment (N m)",...
%     "LineWidth",1,"Marker","*","Color",'b')
% xlabel('Distance from Rocket Bottom (m)')
% title('Bending Moment Loads')
% grid on


%% Minimum Center Rod Sizing

% Axial Force (N) on Gantry Aft Bulkhead
P = abs(AxialLoads.("Running Axial Load (N)")(10));

% Bending Moment (N m) on Gantry Aft Bulkhead
M = abs(ShearBendingLoads.("Bending Moment (N m)")(9));

% Material Yield Stress (Pa)
% Aluminum 6061-T6
o = 240E6;

% Polynomial Constants

a = (pi*o)/4;
b = 0;
c = -P;
d = -8*M;

p = [a b c d];

% Solving for Polynomial Roots
% Finds Minimum Diameter for stress at material's yield strength(m)
sol = roots(p); % m

% Removing Imaginary Numbers
D = sol(sol==real(sol));


% Removing Negative Numbers
D = num2cell(D);
D = cellfun(@(v) v(v >= 0), D, 'UniformOutput', false);
D = cell2mat(D);

% Meters to Inches Conversion
D_i = D * 39.37008;

% Total Axial Stress (Pa)
Stress = ((4*P)/(pi*D^2)) + ((32*M)/(pi*D^3)); 

% Pascals to psi
% Stress_i = Stress * 0.0001450377;
% fprintf("Minimum diameter for an Aluminum 6061-T6 center rod " + ...
%     "for a FS = 1: %.4f m (%.4f in.)\n",D,D_i);


%% Factor of Safety vs Rod Diameter plot

% Diameter interval of 1/8" to 1" , 1/8" steps
dia = 0.125:0.125:1;

% dia in Metric units 
dia_m = dia./39.37008;
% Axial Stress 
%Conversion of P and M from metric to imperial units

S = ((4*P)./(pi.*(dia_m).^2)) + ((32*M)./(pi.*(dia_m).^3));

% Factor of Safety

FS = o./S;

% figure(Name="Factor of Safety vs. Rod Diameter")
% plot(dia,FS,'Marker','o')
% ylabel('Factor of Safety');
% xlabel('Diameter (in)');
% set(gca,'xtick',0.125:0.125:1)
% title('Factor of Safety vs. Rod Diameter')
% grid on


f(i) = FS(1,3);
t(i) = ORSimu.("# Time (s)")(Maxvalueindex);



end

[minFoS, imin] = min(f); 
xmin = t(imin);
fprintf("Minimum FoS: %.2f",minFoS)

figure(Name="Rod Factor of Safety vs. Time")
hold on
plot(t,f)
xline(0.193,'-',"Launch off Rod",Color= 'b')
xline(1.66,'-', "Motor Burnout",Color= 'b')
xline(17.863,'-',"Apogee",Color= 'b')
xline(18.863,'-',"Recovery Deployment",Color= 'b')
ylabel('FoS')
xlabel('Time from lift off (s)')
title('Rod Factor of Safety vs. Time')
grid on

s = scatter(xmin,minFoS);
s.DataTipTemplate.DataTipRows = s.DataTipTemplate.DataTipRows(1:2);
s.DataTipTemplate.DataTipRows(end+1) = ...
    dataTipTextRow("", repmat("Minimum Value", size(10)));
datatip(s);