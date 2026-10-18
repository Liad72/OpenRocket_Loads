</head>
<body class="mw-theme-light" style="zoom: 100%;">
<div class="content">
<h2>Contents</h2>
<div>
<ul>
<li>
<a href="#2">OpenRocket Rocket Load Calculation MATLAB Script</a>
</li>
<li>
<a href="#3">Script Description</a>
</li>
<li>
<a href="#4">Script Requirements</a>
</li>
<li>
<a href="#8">Data Imports</a>
</li>
<li>
<a href="#9">Rocket Image from OpenRocket</a>
</li>
<li>
<a href="#10">Rocket Parameters User Input</a>
</li>
<li>
<a href="#11">Find Angular Acceleration around Pitch Axis</a>
</li>

<li>
<a href="#13">Body Aerodynamic Forces</a>
</li>

<li>
<a href="#22">Axial Loads Table Calculations</a>
</li>
<li>
<a href="#26">Axial Loads Table Print</a>
</li>

<li>
<a href="#28">Shear Bending Loads Calculations</a>
</li>
<li>
<a href="#36">Shear &amp; Bending Moments Loads Table Print</a>
</li>
<li>
<a href="#37">Plot Results</a>
</li>

</ul>
</div>

<h2 id="2">OpenRocket Rocket Load Calculation MATLAB Script</h2>
<h2 id="3">Script Description</h2>
<p>Grabs data from OpenRocket to find the aerodynamic forces acting on the body. Utilizing this, along side with data on each of the components, such as mass, CG and CP locations, the script finds and plots the axial, shear and bending moment loads at a certain points of interest during flight.</p>
<p>
<b>Assumptions:</b>
</p>
<div>
<ul>
<li>Only for times between Launch and Recovery Deployment</li>
<li>2-Dimensional Analysis</li>
<li>Treats forces as acting on points, i.e. center of gravity (CG) for inertial loads or center of pressure (CP) for aerodynamic loads.</li>
<li>Rocket is treated as a free-free beam</li>
</ul>
</div>
<h2 id="4">Script Requirements</h2>
<p>Currently requires four data imports from OpenRocket.</p>
<p>
<b>Set OpenRocket units to base metric units</b>
</p>
<p>
<img width="333" height="307" alt="Units" src="https://github.com/user-attachments/assets/59230c6d-d11a-44df-bb2d-3504fddfe22c" /> </p>
<p>1. <b>"ORSimu" is a Simulation .csv Export using base metric units with additional custom expressions "Dynamic Pressure" and "Q * AoA" included.</b>
</p>
<p>
<img width="302" height="155" alt="Expression1" src="https://github.com/user-attachments/assets/b3021bbf-e647-4100-9e7c-c14ffee5cccf" /> </p>
<p>
<img width="300" height="154" alt="Expression2" src="https://github.com/user-attachments/assets/41fa97c0-382d-4b77-a58c-fe452fdb3451" /> </p>
<p>
<img width="476" height="352" alt="SimuExport" src="https://github.com/user-attachments/assets/0cd49c06-bc96-4e91-8325-13a200ca09d6" /> </p>
<p>2. <b>"ORCompAoA is a Component Analysis .csv Export of Variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Angle of Attack" with Minimum set to "0.00" , Maximum set to "3.14", and Step size set to "0.01" rad.</b>
</p>
<p>
<img width="470" height="320" alt="CompM" src="https://github.com/user-attachments/assets/33a43317-8a05-4fb1-9971-6ab8bdaaf8c1" /> </p>
<p>3. <b>"ORCompM is a Component Analysis .csv export of variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Mach Number" with Minimum set to "0.00", Maximum set to "3.000", and Step size set to "0.001".</b>
</p>
<p>
<img width="471" height="321" alt="CompAoA" src="https://github.com/user-attachments/assets/c2b5de21-59b1-479f-b297-ca49a254dd8b" /> </p>
<p>4. <b>"ORComp" is a spreadsheet copying "Component", "Aggregate Mass (kg), "Aggregate CG Location (m)" columns from the Stability tab in the Component Analysis Window.</b> Exclude "Total Rocket" row</p>
<p>
<img width="470" height="320" alt="Comp" src="https://github.com/user-attachments/assets/9612ba7c-864d-4ebb-a3fa-e8bb5cde611b" /> </p>
<p>
<img width="476" height="279" alt="CompExcel" src="https://github.com/user-attachments/assets/b05fe8c7-7528-4a8a-b3e2-706418fb7026" /> </p>
<h2 id="8">Data Imports</h2>
<pre class="codeinput">ORSimu = readtable(<span class="string">"ORSimu_K695.csv"</span>, <span class="keyword">...</span>
    VariableNamingRule=<span class="string">"preserve"</span>);
ORCompAoA = readtable(<span class="string">"ORCompAoA_K695.csv"</span>, <span class="keyword">...</span>
    VariableNamingRule=<span class="string">"preserve"</span>);
ORCompM = readtable(<span class="string">"ORCompM_K695.csv"</span>, <span class="keyword">...</span>
    VariableNamingRule=<span class="string">"preserve"</span>);
ORComp = readtable(<span class="string">"ORComp_K695.xlsx"</span>, <span class="keyword">...</span>
    VariableNamingRule=<span class="string">"preserve"</span>);

<span class="comment">% Removing NaN rows from Simulation Data</span>
ORSimu = rmmissing(ORSimu);
</pre>
<h2 id="9">Rocket Image from OpenRocket</h2>
<p>
<img width="890" height="245" alt="OR_rocket" src="https://github.com/user-attachments/assets/affa0b45-befc-40ff-a6be-423df68b88a3" /> </p>
<h2 id="10">Rocket Parameters User Input</h2>
<p>Script currently requires the below variables to be manually inputted in order to function.</p>
<pre class="codeinput"><span class="comment">% Length of rocket (m)</span>
L_rocket = 1.35;

<span class="comment">% Length of Motor (m)</span>
L_motor = 0.41;

<span class="comment">% Motor Name</span>
Name_motor = <span class="string">"K695R"</span>;
</pre>
<h2 id="11">Find Angular Acceleration around Pitch Axis</h2>
<pre class="codeinput"><span class="comment">% Grab Moment of Inertia around Pitch Axis</span>
momentOfInertia = ORSimu{:,<span class="string">"Longitudinal moment of inertia (kg·m²)"</span>};

<span class="comment">% Compute aerodynamic pitching moment coefficient</span>
pitchMomentCoefficient = ORSimu{:,<span class="string">"Pitch moment coefficient (​)"</span>};
dynamicPressure = ORSimu{:,<span class="string">"Dynamic Pressure (Pa)"</span>};
referenceLength = ORSimu{:,<span class="string">"Reference length (m)"</span>};
referenceArea = ORSimu{:,<span class="string">"Reference area (m²)"</span>};

aerodynamicMoment = pitchMomentCoefficient .* dynamicPressure .* <span class="keyword">...</span>
    referenceLength .* referenceArea;

<span class="comment">% Compute angular acceleration from the pitching moment and inertia</span>
R = aerodynamicMoment ./ momentOfInertia;
</pre>

<h2 id="13">Body Aerodynamic Forces</h2>
<p>
<img width="521" height="363" alt="Aerodynamic_Forces" src="https://github.com/user-attachments/assets/4ce18641-0f3c-451c-8395-7e8b05982c86" /> </p>
<p>Image from "Development of an Open Source model rocket simulation software" by Sampo Niskanen, pg 15.</p>
<p>
    <b>Equations Used to Find Body Axis Aligned Aerodynamic Forces</b>
</p>
<p>
<b>Body Aligned Normal Forces (N)</b>
</p>
<p>
<img width="217" height="23" alt="OpenRocketSimulationCalcs_eq02922349710917828537" src="https://github.com/user-attachments/assets/7fea3af3-6428-41c0-b3d5-12d28e59d4b0" /></p>
<p>Where:</p>
<p>
<img width="39" height="19" alt="OpenRocketSimulationCalcs_Copy_eq16806939135775581339" src="https://github.com/user-attachments/assets/9c0245c7-0607-4acd-bc84-e60ec125f1ec" /> = Coefficient of normal force per angle of attack (1/rad)</p>
<p>
<img width="13" height="11" alt="OpenRocketSimulationCalcs_Copy_eq00988259845630519888" src="https://github.com/user-attachments/assets/2a5b757d-7d81-40b4-9a72-99de34d3329e" /> = Angle of attack (rad)</p>
<p>
<img width="10" height="15" alt="OpenRocketSimulationCalcs_Copy_eq08880433698436706605" src="https://github.com/user-attachments/assets/6d8fd459-4c1c-45cd-99ee-a4e8d5d420f8" /> = Dynamic pressure (Pa)</p>
<p>
<img width="40" height="23" alt="OpenRocketSimulationCalcs_Copy_eq01955806243614069371" src="https://github.com/user-attachments/assets/59000b35-d576-4486-8d60-500200aff136" /> = Rocket reference area (m)</p>

<p>
<b>Body Aligned Axial Drag Forces (N)</b>
</p>
<p>
<img width="251" height="23" alt="OpenRocketSimulationCalcs_Copy_eq01114829372544938442" src="https://github.com/user-attachments/assets/6d2e076b-0ddd-4a17-94eb-d3c61b966c26" /></p>
<p>Where:</p>
<p>
<img width="27" height="19" alt="OpenRocketSimulationCalcs_Copy_eq15347956483154149077" src="https://github.com/user-attachments/assets/3b1eb20f-4b9f-4a37-89ac-492c2504bd5c" /> = Coefficient of drag ( )</p>
<p>
<img width="13" height="11" alt="OpenRocketSimulationCalcs_Copy_eq00988259845630519888" src="https://github.com/user-attachments/assets/4349eee6-0d2a-4fa2-a0c7-2726079f4af9" /> = Angle of attack (rad)</p>
<p>
<img width="10" height="15" alt="OpenRocketSimulationCalcs_Copy_eq08880433698436706605" src="https://github.com/user-attachments/assets/c495fa9d-93f9-452a-a1e8-dce76200625e" /> = Dynamic pressure (Pa)</p>
<p>
<img width="40" height="23" alt="OpenRocketSimulationCalcs_Copy_eq01955806243614069371" src="https://github.com/user-attachments/assets/9fffbad5-5b13-4209-9a54-21281a272dae" /> = Rocket reference area (m)</p>

<h2 id="22">Axial Loads Table Calculations</h2>
<p>
<b>Calculating Axial Inertial Load</b>
</p>
<p>Axial Acceleration</p>
<p>
<img src="OpenRocketSimulationCalcs_eq03005067658511029859.png" alt="$$a_x = \frac{(T - \Sigma F_{x,aero})}{m_{rocket}}$$" style="width:125px;height:33px;" /></p>
<p>Where:</p>
<p>
<img src="OpenRocketSimulationCalcs_eq02773292069783016909.png" alt="$T$" style="width:11px;height:11px;" /> = Thrust at time t = max parameter value (N)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq07675689013999866647.png" alt="$\Sigma F_{x,aero}$" style="width:48px;height:15px;" /> = Sum of all axial aerodynamic forces (N)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq17733236153903925514.png" alt="$m_{rocket}$" style="width:41px;height:9px;" /> = Total rocket mass at time t = max parameter value (kg)</p>
<pre class="codeinput">a_x = ((ORSimu.(<span class="string">"Thrust (N)"</span>)(rowindex)) - <span class="keyword">...</span>
    sum(AxialLoads.(<span class="string">"Axial Air Load (N)"</span>))) / <span class="keyword">...</span>
    ORSimu.(<span class="string">"Mass (kg)"</span>)(rowindex);

AxialLoads{:,<span class="string">"Axial Inertial Load (N)"</span>} = AxialLoads{:,<span class="string">"Mass (kg)"</span>} * a_x;

<span class="comment">% Inserting Thrust at max value into Motor Thrust Component Row</span>
AxialLoads{AxialLoads.Component == <span class="string">"Motor Thrust"</span>,<span class="string">"Thrust (N)"</span>} = <span class="keyword">...</span>
    ORSimu.(<span class="string">"Thrust (N)"</span>)(rowindex);
</pre>
<p>
<b>Calculating Combined Axial Load</b>
</p>
<p>Adds the forces acting in the same location</p>
<p>Axial aerodynamic and inertial forces act in the same direction, while thrust acts in the opposite direction.</p>
<p>
<img width="331" height="22" alt="OpenRocketSimulationCalcs_Copy_eq16675476751245057247" src="https://github.com/user-attachments/assets/3daf260c-7a44-4c81-985b-d9cc84f17fba" /></p>
<pre class="codeinput">AxialLoads{:,<span class="string">"Combined Load"</span>} = <span class="keyword">...</span>
    AxialLoads{:,<span class="string">"Axial Air Load (N)"</span>} + <span class="keyword">...</span>
    AxialLoads{:,<span class="string">"Axial Inertial Load (N)"</span>} - AxialLoads{:,<span class="string">"Thrust (N)"</span>};
</pre>
<p>
<b>Calculating Running Axial Load</b>
</p>
<p>Sums all the combined forces up to a station in the rocket</p>
<pre class="codeinput"><span class="keyword">for</span> k=2:size(AxialLoads,1)
    AxialLoads.(<span class="string">"Running Axial Load (N)"</span>)(k) = <span class="keyword">...</span>
        AxialLoads.(<span class="string">"Running Axial Load (N)"</span>)(k-1) + <span class="keyword">...</span>
        AxialLoads.(<span class="string">"Combined Load"</span>)(k);
<span class="keyword">end</span>
</pre>
<h2 id="26">Axial Loads Table Print</h2>
<pre class="codeinput">disp(<span class="string">'Axial Loads Table'</span>)
disp(AxialLoads(:,[<span class="string">"Component"</span> <span class="string">"Mass (kg)"</span> <span class="string">"Force Application (m)"</span> <span class="keyword">...</span>
    <span class="string">"Axial Inertial Load (N)"</span> <span class="string">"Axial Air Load (N)"</span>]))
disp(<span class="string">'Continued...'</span>)
disp(AxialLoads(:,[<span class="string">"Component"</span> <span class="string">"Thrust (N)"</span> <span class="string">"Combined Load"</span> <span class="keyword">...</span>
    <span class="string">"Running Axial Load (N)"</span>]))
</pre>
<pre class="codeoutput">Axial Loads Table
                             Component                             Mass (kg)    Force Application (m)    Axial Inertial Load (N)    Axial Air Load (N)
    ___________________________________________________________    _________    _____________________    _______________________    __________________

    "Rocket Bottom"                                                       0                   0                       0                        0      
    "Motor Thrust"                                                        0                   0                       0                        0      
    "Thrust Plate"                                                  0.18574           0.0026316                  11.097                        0      
    "Aluminum Aft Centering 54mm"                                   0.14209            0.018919                  8.4893                        0      
    "Fins"                                                           0.1121            0.085909                  6.6972                        0      
    "Fins CP"                                                             0               0.113                       0                   12.729      
    "K695R"                                                           0.599             0.16236                  35.787                        0      
    "Aluminum Forward Centering 54mm"                               0.14209             0.17132                  8.4893                        0      
    "Motor Section"                                                 0.52937             0.29346                  31.627                   25.988      
    "Forward Centering Ring"                                       0.092871             0.36014                  5.5485                        0      
    "Aft Bulkhead"                                                      0.3             0.57286                  17.923                        0      
    "Gantry Section"                                                0.23016             0.71256                  13.751                   4.5612      
    "Gantry"                                                          1.134             0.71256                  67.749                        0      
    "Central Rod"                                                  0.023915             0.71256                  1.4288                        0      
    "Forward Bulkhead"                                                  0.3             0.85226                  17.923                        0      
    "Recovery Section"                                             0.092064             0.89036                  5.5003                        0      
    "Recovery"                                                       3.1751             0.92846                   189.7                        0      
    "Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]"               0.20695              1.0301                  12.364                        0      
    "Nose Cone"                                                     0.24072              1.0942                  14.382                        0      
    "Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)"    0.032885              1.1063                  1.9647                        0      
    "Nosecone CP"                                                         0               1.159                       0                   5.0916      
    "Rocket Tip"                                                          0                1.35                       0                        0      

Continued...
                             Component                             Thrust (N)    Combined Load    Running Axial Load (N)
    ___________________________________________________________    __________    _____________    ______________________

    "Rocket Bottom"                                                       0               0                     0       
    "Motor Thrust"                                                   498.79         -498.79               -498.79       
    "Thrust Plate"                                                        0          11.097               -487.69       
    "Aluminum Aft Centering 54mm"                                         0          8.4893                -479.2       
    "Fins"                                                                0          6.6972                -472.5       
    "Fins CP"                                                             0          12.729               -459.77       
    "K695R"                                                               0          35.787               -423.99       
    "Aluminum Forward Centering 54mm"                                     0          8.4893                -415.5       
    "Motor Section"                                                       0          57.615               -357.88       
    "Forward Centering Ring"                                              0          5.5485               -352.33       
    "Aft Bulkhead"                                                        0          17.923               -334.41       
    "Gantry Section"                                                      0          18.312                -316.1       
    "Gantry"                                                              0          67.749               -248.35       
    "Central Rod"                                                         0          1.4288               -246.92       
    "Forward Bulkhead"                                                    0          17.923                  -229       
    "Recovery Section"                                                    0          5.5003                -223.5       
    "Recovery"                                                            0           189.7               -33.797       
    "Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]"                     0          12.364               -21.433       
    "Nose Cone"                                                           0          14.382               -7.0511       
    "Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)"           0          1.9647               -5.0864       
    "Nosecone CP"                                                         0          5.0916              0.005222       
    "Rocket Tip"                                                          0               0              0.005222       

</pre>

<h2 id="28">Shear Bending Loads Calculations</h2>
<p>
<b>Calculating Normal Inertial Loads</b>
</p>
<p>Lateral Acceleration:</p>
<p>
<img src="OpenRocketSimulationCalcs_eq00429700576116896963.png" alt="$$a_y = \frac{\Sigma F_{y,aero}}{m_{rocket}}$$" style="width:84px;height:33px;" /></p>
<p>Where:</p>
<p>
<img src="OpenRocketSimulationCalcs_eq03460421346065895932.png" alt="$\Sigma F_{y,aero}$" style="width:48px;height:15px;" /> = Sum of all normal aerodynamic forces (N)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq17733236153903925514.png" alt="$m_{rocket}$" style="width:41px;height:9px;" /> = Total rocket mass at time t = max parameter value (kg)</p>
<pre class="codeinput">a_y = sum(ShearBendingLoads.(<span class="string">"Normal Air Load (N)"</span>)) / <span class="keyword">...</span>
    ORSimu.(<span class="string">"Mass (kg)"</span>)(rowindex);
</pre>
<p>
<img src="OpenRocketSimulationCalcs_eq16418167290893286189.png" alt="$$F_{y,inertial} = a_y*m_i$$" style="width:117px;height:15px;" /></p>
<pre class="codeinput">ShearBendingLoads{:,<span class="string">"Normal Inertial Load (N)"</span>} = <span class="keyword">...</span>
    ShearBendingLoads{:,<span class="string">"Mass (kg)"</span>} * a_y;
</pre>
<p>
<b>Calculating Rotational Inertial Load</b>
</p>
<pre class="codeinput"><span class="comment">% Rotational Inertial Force:</span>
<span class="comment">%</span>
<span class="comment">% $$F_R = R * m_i * (x_{CG} - x_i)$$</span>
<span class="comment">%</span>
<span class="comment">% Where:</span>
<span class="comment">%</span>
<span class="comment">% R = Angular Acceleration ($\frac{rad}{s^2}$)</span>
<span class="comment">%</span>
<span class="comment">% $m_i$  = Item mass (kg)</span>
<span class="comment">%</span>
<span class="comment">% $x_{CG}$  = Rocket CG measured from rocket bottom (m)</span>
<span class="comment">%</span>
<span class="comment">% $x_i$  = Item mass position measured from rocket bottom (m)</span>

<span class="comment">% Rocket CG Location Measured from bottom of rocket</span>
Rocket_CG = L_rocket - ORSimu.(<span class="string">"CG location (m)"</span>)(rowindex);

ShearBendingLoads{:,<span class="string">"Rotational Inertial Load (N)"</span>} = <span class="keyword">...</span>
    -ShearBendingLoads{:,<span class="string">"Mass (kg)"</span>} * <span class="keyword">...</span>
    R(rowindex) .* <span class="keyword">...</span>
    (ShearBendingLoads{:,<span class="string">"Force Application (m)"</span>} - Rocket_CG);
</pre>
<p>
<b>Calculating Combined Loads</b>
</p>
<p>Adds the forces acting in the same location</p>
<p>
<img src="OpenRocketSimulationCalcs_eq03704615971877663828.png" alt="$$F_{y,combined} = F_{y,aero} - F_{y,inertial} - F_R$$" style="width:226px;height:15px;" /></p>
<p>Inertial forces oppose aerodynamic forces, while rotational inertial forces direction depends on the direction of angular acceleration</p>
<pre class="codeinput">ShearBendingLoads{:,<span class="string">"Combined Load"</span>} = ShearBendingLoads<span class="keyword">...</span>
    {:,<span class="string">"Normal Air Load (N)"</span>} - ShearBendingLoads<span class="keyword">...</span>
    {:,<span class="string">"Normal Inertial Load (N)"</span>} - ShearBendingLoads<span class="keyword">...</span>
    {:,<span class="string">"Rotational Inertial Load (N)"</span>};
</pre>
<p>
<b>Calculating Total Shear</b>
</p>
<p>Sums all the normal forces up to a station in the rocket</p>
<pre class="codeinput"><span class="keyword">for</span> j=2:size(ShearBendingLoads,1)
    ShearBendingLoads.(<span class="string">"Total Shear Load (N)"</span>)(j) = <span class="keyword">...</span>
        ShearBendingLoads.(<span class="string">"Total Shear Load (N)"</span>)(j-1) + <span class="keyword">...</span>
        ShearBendingLoads.(<span class="string">"Combined Load"</span>)(j);
<span class="keyword">end</span>
</pre>
<p>
<b>Calculating Bending Moment</b>
</p>
<p>Finds the bending moment at each by taking the area under the shear loads plot using MATLAB function cumtrapz</p>
<pre class="codeinput">ShearBendingLoads{:,<span class="string">"Bending Moment (N m)"</span>} = <span class="keyword">...</span>
cumtrapz(ShearBendingLoads{:,<span class="string">"Force Application (m)"</span>}, <span class="keyword">...</span>
ShearBendingLoads{:,<span class="string">"Total Shear Load (N)"</span>});
</pre>
<h2 id="36">Shear &amp; Bending Moments Loads Table Print</h2>
<pre class="codeinput">disp(<span class="string">'Shear &amp; Bending Moments Loads Table'</span>)
disp(ShearBendingLoads(:,[<span class="string">"Component"</span> <span class="string">"Mass (kg)"</span> <span class="keyword">...</span>
    <span class="string">"Force Application (m)"</span> <span class="string">"Normal Inertial Load (N)"</span>]))
disp(<span class="string">'Continued...'</span>)
disp(ShearBendingLoads(:,[<span class="string">"Component"</span> <span class="string">"Rotational Inertial Load (N)"</span> <span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span> <span class="string">"Combined Load"</span>]))
disp(<span class="string">'Continued...'</span>)
disp(ShearBendingLoads(:,[<span class="string">"Component"</span> <span class="string">"Total Shear Load (N)"</span> <span class="keyword">...</span>
    <span class="string">"Bending Moment (N m)"</span>]))
</pre>
<pre class="codeoutput">Shear &amp; Bending Moments Loads Table
                             Component                             Mass (kg)    Force Application (m)    Normal Inertial Load (N)
    ___________________________________________________________    _________    _____________________    ________________________

    "Rocket Bottom"                                                       0                   0                         0        
    "Thrust Plate"                                                  0.18574           0.0026316                   0.16758        
    "Aluminum Aft Centering 54mm"                                   0.14209            0.018919                    0.1282        
    "Fins"                                                           0.1121            0.085909                   0.10114        
    "Fins CP"                                                             0               0.113                         0        
    "K695R"                                                           0.599             0.16236                   0.54043        
    "Aluminum Forward Centering 54mm"                               0.14209             0.17132                    0.1282        
    "Motor Section"                                                 0.52937             0.29346                   0.47761        
    "Forward Centering Ring"                                       0.092871             0.36014                   0.08379        
    "Aft Bulkhead"                                                      0.3             0.57286                   0.27067        
    "Gantry Section"                                                0.23016             0.71256                   0.20765        
    "Gantry"                                                          1.134             0.71256                    1.0231        
    "Central Rod"                                                  0.023915             0.71256                  0.021577        
    "Forward Bulkhead"                                                  0.3             0.85226                   0.27067        
    "Recovery Section"                                             0.092064             0.89036                  0.083062        
    "Recovery"                                                       3.1751             0.92846                    2.8647        
    "Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]"               0.20695              1.0301                   0.18672        
    "Nose Cone"                                                     0.24072              1.0942                   0.21719        
    "Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)"    0.032885              1.1063                   0.02967        
    "Nosecone CP"                                                         0               1.159                         0        
    "Rocket Tip"                                                          0                1.35                         0        

Continued...
                             Component                             Rotational Inertial Load (N)    Normal Air Load (N)    Combined Load
    ___________________________________________________________    ____________________________    ___________________    _____________

    "Rocket Bottom"                                                                  0                         0                    0  
    "Thrust Plate"                                                             0.28119                         0             -0.44877  
    "Aluminum Aft Centering 54mm"                                              0.21011                         0             -0.33831  
    "Fins"                                                                     0.14955                         0             -0.25068  
    "Fins CP"                                                                        0                     4.519                4.519  
    "K695R"                                                                    0.70028                         0              -1.2407  
    "Aluminum Forward Centering 54mm"                                          0.16337                         0             -0.29157  
    "Motor Section"                                                            0.46908                  0.084864             -0.86182  
    "Forward Centering Ring"                                                  0.068929                         0             -0.15272  
    "Aft Bulkhead"                                                            0.084916                         0             -0.35558  
    "Gantry Section"                                                        -0.0042532                  0.037128             -0.16627  
    "Gantry"                                                                 -0.020955                         0              -1.0021  
    "Central Rod"                                                          -0.00044194                         0            -0.021135  
    "Forward Bulkhead"                                                       -0.096003                         0             -0.17466  
    "Recovery Section"                                                       -0.037032                         0            -0.046029  
    "Recovery"                                                                 -1.5383                         0              -1.3264  
    "Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]"                         -0.14565                         0            -0.041068  
    "Nose Cone"                                                               -0.20276                         0            -0.014428  
    "Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)"              -0.028553                         0           -0.0011171  
    "Nosecone CP"                                                                    0                    2.1608               2.1608  
    "Rocket Tip"                                                                     0                         0                    0  

Continued...
                             Component                             Total Shear Load (N)    Bending Moment (N m)
    ___________________________________________________________    ____________________    ____________________

    "Rocket Bottom"                                                             0                        0     
    "Thrust Plate"                                                       -0.44877              -0.00059049     
    "Aluminum Aft Centering 54mm"                                        -0.78708                -0.010655     
    "Fins"                                                                -1.0378                -0.071778     
    "Fins CP"                                                              3.4812                -0.038679     
    "K695R"                                                                2.2405                  0.10254     
    "Aluminum Forward Centering 54mm"                                       1.949                   0.1213     
    "Motor Section"                                                        1.0871                  0.30672     
    "Forward Centering Ring"                                              0.93442                  0.37412     
    "Aft Bulkhead"                                                        0.57884                  0.53507     
    "Gantry Section"                                                      0.41256                  0.60432     
    "Gantry"                                                             -0.58958                  0.60432     
    "Central Rod"                                                        -0.61072                  0.60432     
    "Forward Bulkhead"                                                   -0.78538                   0.5068     
    "Recovery Section"                                                   -0.83141                    0.476     
    "Recovery"                                                            -2.1578                  0.41906     
    "Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]"                     -2.1989                  0.19774     
    "Nose Cone"                                                           -2.2133                 0.056177     
    "Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)"           -2.2144                 0.029543     
    "Nosecone CP"                                                       -0.053552                -0.030261     
    "Rocket Tip"                                                        -0.053552                -0.040489     

</pre>
<h2 id="37">Plot Results</h2>

<img width="724" height="422" alt="OpenRocketSimulationCalcs_01" src="https://github.com/user-attachments/assets/64bee167-374c-4920-86f3-c5f688bd5f48" /> 
<img width="724" height="422" alt="OpenRocketSimulationCalcs_02" src="https://github.com/user-attachments/assets/f2666118-81d8-4a20-8442-4ed39d1fe739" />
<img width="724" height="422" alt="OpenRocketSimulationCalcs_03" src="https://github.com/user-attachments/assets/b4a53a36-1127-4955-a9a9-c561c6a70e24" />

<br />
<a href="https://www.mathworks.com/products/matlab/">Published with MATLAB® R2026b</a>
<br />
</p>
</div>

</body></html>
