[OpenRocketSimulationCalcs.html](https://github.com/user-attachments/files/33609413/OpenRocketSimulationCalcs.html)
<img width="470" height="320" alt="CompM" src="https://github.com/user-attachments/assets/4e51486a-0ef3-42a2-83bb-ac2408a85f0e" />
<img width="476" height="279" alt="CompExcel" src="https://github.com/user-attachments/assets/354b57b9-7d2f-4c3d-9b6a-0dc29c1408b7" />
<img width="471" height="321" alt="CompAoA" src="https://github.com/user-attachments/assets/bd7ff833-3c15-4536-a5ec-eda3c57bbc13" />
<img width="470" height="320" alt="Comp" src="https://github.com/user-attachments/assets/d1675789-ba03-4907-aa0c-2e92642386df" />
<img width="521" height="363" alt="Aerodynamic_Forces" src="https://github.com/user-attachments/assets/c98228be-cd49-4b4d-8bae-9a00f045a4ca" />
<img width="300" height="154" alt="Expression2" src="https://github.com/user-attachments/assets/6791f7c7-8de8-477c-a7b1-f588080bcef7" />
<img width="302" height="155" alt="Expression1" src="https://github.com/user-attachments/assets/1ecbab05-a730-4e5c-a0cd-ea4cd94b98f0" />

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"><html xmlns="http://www.w3.org/1999/xhtml" data-mw-follows-matlab-theme="false"><head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<!--
This HTML was auto-generated from MATLAB code.
To make changes, update the MATLAB code and republish this document.
      -->
<title>OpenRocketSimulationCalcs</title>
<meta name="generator" content="MATLAB 26.2" />
<link rel="schema.DC" href="http://purl.org/dc/elements/1.1/" />
<meta name="DC.date" content="2026-10-17" />
<meta name="DC.source" content="OpenRocketSimulationCalcs.m" />
<style type="text/css">
html,body,div,span,applet,object,iframe,h1,h2,h3,h4,h5,h6,p,blockquote,pre,a,abbr,acronym,address,big,cite,code,del,dfn,em,font,img,ins,kbd,q,s,samp,small,strike,strong,tt,var,b,u,i,center,dl,dt,dd,ol,ul,li,fieldset,form,label,legend,table,caption,tbody,tfoot,thead,tr,th,td{margin:0;padding:0;border:0;outline:0;font-size:100%;vertical-align:baseline;background:transparent}body{line-height:1}ol,ul{list-style:none}blockquote,q{quotes:none}blockquote:before,blockquote:after,q:before,q:after{content:'';content:none}:focus{outine:0}ins{text-decoration:none}del{text-decoration:line-through}table{border-collapse:collapse;border-spacing:0}

html { min-height:100%; margin-bottom:1px; }
html body { height:100%; margin:0px; font-family:Arial, Helvetica, sans-serif; font-size:10px; color:#000; line-height:140%; background:#fff none; overflow-y:scroll; }
html body td { vertical-align:top; text-align:left; }

h1 { padding:0px; margin:0px 0px 25px; font-family:Arial, Helvetica, sans-serif; font-size:1.5em; color:#d55000; line-height:100%; font-weight:normal; }
h2 { padding:0px; margin:0px 0px 8px; font-family:Arial, Helvetica, sans-serif; font-size:1.2em; color:#000; font-weight:bold; line-height:140%; border-bottom:1px solid #d6d4d4; display:block; }
h3 { padding:0px; margin:0px 0px 5px; font-family:Arial, Helvetica, sans-serif; font-size:1.1em; color:#000; font-weight:bold; line-height:140%; }

a { color:#005fce; text-decoration:none; }
a:hover { color:#005fce; text-decoration:underline; }
a:visited { color:#004aa0; text-decoration:none; }

p { padding:0px; margin:0px 0px 20px; }
img { padding:0px; margin:0px 0px 20px; border:none; }
p img, pre img, tt img, li img, h1 img, h2 img { margin-bottom:0px; }

ul { padding:0px; margin:0px 0px 20px 23px; list-style:square; }
ul li { padding:0px; margin:0px 0px 7px 0px; }
ul li ul { padding:5px 0px 0px; margin:0px 0px 7px 23px; }
ul li ol li { list-style:decimal; }
ol { padding:0px; margin:0px 0px 20px 0px; list-style:decimal; }
ol li { padding:0px; margin:0px 0px 7px 23px; list-style-type:decimal; }
ol li ol { padding:5px 0px 0px; margin:0px 0px 7px 0px; }
ol li ol li { list-style-type:lower-alpha; }
ol li ul { padding-top:7px; }
ol li ul li { list-style:square; }

.content { font-size:1.2em; line-height:140%; padding: 20px; }

pre, code { font-size:12px; }
tt { font-size: 1.2em; }
pre { margin:0px 0px 20px; }
pre.codeinput { padding:10px; border:1px solid #d3d3d3; background:#f7f7f7; }
pre.codeoutput { padding:10px 11px; margin:0px 0px 20px; color:#4c4c4c; }
pre.error { color:red; }

@media print { pre.codeinput, pre.codeoutput { word-wrap:break-word; width:100%; } }

span.keyword { color:#0000FF }
span.comment { color:#228B22 }
span.string { color:#A020F0 }
span.untermstring { color:#B20000 }
span.syscmd { color:#B28C00 }
span.typesection { color:#A0522D }

.footer { width:auto; padding:10px 0px; margin:25px 0px 0px; border-top:1px dotted #878787; font-size:0.8em; line-height:140%; font-style:italic; color:#878787; text-align:left; float:none; }
.footer p { margin:0px; }
.footer a { color:#878787; }
.footer a:hover { color:#878787; text-decoration:underline; }
.footer a:visited { color:#878787; }

table th { padding:7px 5px; text-align:left; vertical-align:middle; border: 1px solid #d6d4d4; font-weight:bold; }
table td { padding:7px 5px; text-align:left; vertical-align:top; border:1px solid #d6d4d4; }





  </style>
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
<a href="#12">Loading at a Row Index</a>
</li>
<li>
<a href="#13">Body Aerodynamic Forces</a>
</li>
<li>
<a href="#18">Body Components Center of Pressures</a>
</li>
<li>
<a href="#19">Basic Info Table</a>
</li>
<li>
<a href="#20">Basic Info Table Print</a>
</li>
<li>
<a href="#21">Axial Loads Table Setup</a>
</li>
<li>
<a href="#22">Axial Loads Table Calculations</a>
</li>
<li>
<a href="#26">Axial Loads Table Print</a>
</li>
<li>
<a href="#27">Shear and Bending Loads Table Setup</a>
</li>
<li>
<a href="#28">Shear Bending Loads Calculations</a>
</li>
<li>
<a href="#36">Shear &amp; Bending Moments Loads Table Print</a>
</li>
<li>
<a href="#37">Plotting</a>
</li>
<li>
<a href="#38">Center Rod Sizing</a>
</li>
<li>
<a href="#39">Minimum Center Rod Sizing</a>
</li>
<li>
<a href="#40">Factor of Safety vs Rod Diameter plot</a>
</li>
</ul>
</div>
<pre class="codeinput">clc
clear
</pre>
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
<img vspace="5" hspace="5" src="Units.PNG" alt="" /> </p>
<p>1. <b>"ORSimu" is a Simulation .csv Export using base metric units with additional custom expressions "Dynamic Pressure" and "Q * AoA" included.</b>
</p>
<p>
<img vspace="5" hspace="5" src="Expression1.PNG" alt="" /> </p>
<p>
<img vspace="5" hspace="5" src="Expression2.PNG" alt="" /> </p>
<p>
<img vspace="5" hspace="5" src="SimuExport.PNG" alt="" /> </p>
<p>2. <b>"ORCompAoA is a Component Analysis .csv Export of Variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Angle of Attack" with Minimum set to "0.00" , Maximum set to "3.14", and Step size set to "0.01" rad.</b>
</p>
<p>
<img vspace="5" hspace="5" src="CompM.PNG" alt="" /> </p>
<p>3. <b>"ORCompM is a Component Analysis .csv export of variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Mach Number" with Minimum set to "0.00", Maximum set to "3.000", and Step size set to "0.001".</b>
</p>
<p>
<img vspace="5" hspace="5" src="CompAoA.PNG" alt="" /> </p>
<p>4. <b>"ORComp" is a spreadsheet copying "Component", "Aggregate Mass (kg), "Aggregate CG Location (m)" columns from the Stability tab in the Component Analysis Window.</b> Exclude "Total Rocket" row</p>
<p>
<img vspace="5" hspace="5" src="Comp.PNG" alt="" /> </p>
<p>
<img vspace="5" hspace="5" src="CompExcel.PNG" alt="" /> </p>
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
<img vspace="5" hspace="5" src="OR_rocket.png" alt="" /> </p>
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
<h2 id="12">Loading at a Row Index</h2>
<p>Finds a row index in ORSimu table.Then finds Mach # and Angle of Attack at that corresponding row index.</p>
<pre class="codeinput"><span class="comment">% *Uncomment to find row index at some max parameter value. Such as</span>
<span class="comment">% "Total acceleration (m/s²)", "Dynamic Pressure (Pa)", or "Q * AoA (Pa)"</span>
[Value, rowindex] = maxk(ORSimu.(<span class="string">"Q * AoA (Pa)"</span>),1);


<span class="comment">% Uncomment to manually set row index</span>
<span class="comment">% rowindex = 328;</span>

<span class="comment">% Mach # at row index</span>

Mach = ORSimu.(<span class="string">"Mach number (​)"</span>)(rowindex);

<span class="comment">% Mach Numbers in ORCompM table go from 0 to 3.00 in steps of 0.001.</span>
<span class="comment">% To find the row index for a mach number then, index = (Mach# * 1000) + 1</span>

M_index = int16((Mach * 1000) + 1);

<span class="comment">% Angle of Attack at row index</span>
AoA = ORSimu.(<span class="string">"Angle of attack (rad)"</span>)(rowindex);

<span class="comment">% Angle of Attack (rad) in ORCompAoA table go from 0 to 3.14 in steps</span>
<span class="comment">% of 0.01. To find the row index for an angle of attack then, index =</span>
<span class="comment">% (AoA * 100) + 1</span>

AoA_valuerounded = round(AoA,2);
AoA_index = int16((AoA_valuerounded * 100) + 1);


<span class="comment">% Dynamic Pressure at max parameter value (Pa)</span>
Q = ORSimu.(<span class="string">"Dynamic Pressure (Pa)"</span>)(rowindex);
</pre>
<h2 id="13">Body Aerodynamic Forces</h2>
<p>
<img vspace="5" hspace="5" src="Aerodynamic_Forces.PNG" alt="" /> </p>
<p>Image from "Development of an Open Source model rocket simulation software" by Sampo Niskanen, pg 15.</p>
<p>
<b>Body Aligned Normal Forces (N)</b>
</p>
<p>
<img src="OpenRocketSimulationCalcs_eq02922349710917828537.png" alt="$$N = C_{N\alpha} * \alpha * q * A_{ref}$$" style="width:145px;height:15px;" /></p>
<p>Where:</p>
<p>
<img src="OpenRocketSimulationCalcs_eq16806939135775581339.png" alt="$C_{N\alpha}$" style="width:26px;height:13px;" /> = Coefficient of normal force per angle of attack (\frac{1}{rad})</p>
<p>
<img src="OpenRocketSimulationCalcs_eq00988259845630519888.png" alt="$\alpha$" style="width:9px;height:7px;" /> = Angle of attack (rad)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq08880433698436706605.png" alt="$q$" style="width:7px;height:10px;" /> = Dynamic pressure (Pa)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq01955806243614069371.png" alt="$A_{ref}$" style="width:27px;height:15px;" /> = Rocket reference area (m)</p>
<pre class="codeinput">C1 = Q * ORSimu.(<span class="string">"Reference area (m²)"</span>)(rowindex) *<span class="keyword">...</span>
    AoA;

Nosecone_N = ORCompAoA.(<span class="string">"CNα (Nose Cone) (​)"</span>)(AoA_index) * C1;
GantrySection_N = ORCompAoA.(<span class="string">"CNα (Gantry Section) (​)"</span>)(AoA_index) * C1;
MotorSection_N = ORCompAoA.(<span class="string">"CNα (Motor Section) (​)"</span>)(AoA_index) * C1;
RecoverySection_N = ORCompAoA.(<span class="string">"CNα (Recovery Section) (​)"</span>)(AoA_index)* C1;
Fins_N = ORCompAoA.(<span class="string">"CNα (Fins) (​)"</span>)(AoA_index) * C1;
</pre>
<p>
<b>Body Aligned Axial Drag Forces (N)</b>
</p>
<p>
<img src="OpenRocketSimulationCalcs_eq01114829372544938442.png" alt="$$D_A = C_D * q * A_{ref} * \cos{\alpha}$$" style="width:167px;height:15px;" /></p>
<p>Where:</p>
<p>
<img src="OpenRocketSimulationCalcs_eq15347956483154149077.png" alt="$C_D$" style="width:18px;height:13px;" /> = Coefficient of drag ()</p>
<p>
<img src="OpenRocketSimulationCalcs_eq00988259845630519888.png" alt="$\alpha$" style="width:9px;height:7px;" /> = Angle of attack (rad)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq08880433698436706605.png" alt="$q$" style="width:7px;height:10px;" /> = Dynamic pressure (Pa)</p>
<p>
<img src="OpenRocketSimulationCalcs_eq01955806243614069371.png" alt="$A_{ref}$" style="width:27px;height:15px;" /> = Rocket reference area (m)</p>
<pre class="codeinput">C2 = Q * ORSimu.(<span class="string">"Reference area (m²)"</span>)(rowindex) *<span class="keyword">...</span>
    cos(AoA);

Nosecone_D = ORCompM.(<span class="string">"Total CD (Nose Cone) (​)"</span>)(M_index) * C2;
GantrySection_D = ORCompM.(<span class="string">"Total CD (Gantry Section) (​)"</span>)(M_index) * C2;
MotorSection_D = ORCompM.(<span class="string">"Total CD (Motor Section) (​)"</span>)(M_index) * C2;
RecoverySection_D = ORCompM.(<span class="string">"Total CD (Recovery Section) (​)"</span>)(M_index)*C2;
Fins_D = ORCompM.(<span class="string">"Total CD (Fins) (​)"</span>)(M_index) * C2;
</pre>
<p>Make sure to include all rocket body sections when adapting the code for another rocket.</p>
<h2 id="18">Body Components Center of Pressures</h2>
<p>Measured from rocket tip (m) in OpenRocket</p>
<pre class="codeinput"><span class="comment">% Changes with Angle of Attack in OpenRocket</span>
Nosecone_CP = ORCompAoA.(<span class="string">"CP (Nose Cone) (m)"</span>)(AoA_index);

<span class="comment">% Changes with Mach # in OpenRocket</span>
Fins_CP = ORCompM.(<span class="string">"CP (Fins) (m)"</span>)(M_index);


<span class="comment">% Cylindrical Body Components have a Center of Pressure in the same</span>
<span class="comment">% location as their Center of Gravity</span>
</pre>
<h2 id="19">Basic Info Table</h2>
<pre class="codeinput"><span class="comment">% Table Creation</span>
BasicInfo = table(ORComp{:,<span class="string">"Component"</span>},ORComp{:,<span class="string">"Aggregate Mass (kg)"</span>},<span class="keyword">...</span>
    ORComp{:,<span class="string">"Aggregate CG Location (m)"</span>}, <span class="keyword">...</span>
    VariableNames = [<span class="string">"Component"</span> <span class="string">"Mass (kg)"</span> <span class="string">"Force Application (m)"</span>]);

<span class="comment">% First column are all the components of the rocket, second column are the</span>
<span class="comment">% aggregate masses of each component. Third column are the center of</span>
<span class="comment">% gravity of each component, these are the locations where inertial</span>
<span class="comment">% loads will act.</span>


<span class="comment">% Adding Center of Pressure of Nosecone and Fins to table as separate</span>
<span class="comment">% components. Then adding rocket tip and bottom locations.</span>

tabledataaddtion = {<span class="string">'Rocket Tip'</span> 0 0; <span class="string">'Nosecone CP'</span> 0 Nosecone_CP;<span class="keyword">...</span>
    <span class="string">'Fins CP'</span> 0 Fins_CP; <span class="string">'Rocket Bottom'</span> 0 L_rocket};

BasicInfo(end+1,:) = tabledataaddtion(1,:);
BasicInfo(end+1,:) = tabledataaddtion(2,:);
BasicInfo(end+1,:) = tabledataaddtion(3,:);
BasicInfo(end+1,:) = tabledataaddtion(4,:);


<span class="comment">% Change measuring from rocket tip to measuring from rocket bottom</span>
BasicInfo{:,<span class="string">"Force Application (m)"</span>} = L_rocket - <span class="keyword">...</span>
    BasicInfo{:,<span class="string">"Force Application (m)"</span>};

<span class="comment">% Correcting Motor CG using change in overall rocket CG from t = 0</span>
<span class="comment">% to t = max parameter value time</span>
CGchange = ORSimu.(<span class="string">"CG location (m)"</span>)(1) - <span class="keyword">...</span>
    ORSimu.(<span class="string">"CG location (m)"</span>)(rowindex);

<span class="comment">% Correcting Motor CG</span>
BasicInfo{BasicInfo.Component == Name_motor,<span class="string">"Force Application (m)"</span>} = <span class="keyword">...</span>
    BasicInfo{BasicInfo.Component == Name_motor,<span class="string">"Force Application (m)"</span>}<span class="keyword">...</span>
    - CGchange;

<span class="comment">% Correcting Motor Mass</span>
BasicInfo{BasicInfo.Component == Name_motor,<span class="string">"Mass (kg)"</span>} = <span class="keyword">...</span>
    ORSimu.(<span class="string">"Motor mass (kg)"</span>)(rowindex);

<span class="comment">% Sorting Force Application column from least to greatest</span>
<span class="comment">% (Rocket Bottom to Rocket Tip)</span>
BasicInfo = sortrows(BasicInfo,<span class="string">"Force Application (m)"</span>,<span class="string">"ascend"</span>);
</pre>
<h2 id="20">Basic Info Table Print</h2>
<pre class="codeinput">disp(<span class="string">'Basic Info Table'</span>)
disp(BasicInfo)
</pre>
<pre class="codeoutput">Basic Info Table
                              Component                              Mass (kg)    Force Application (m)
    _____________________________________________________________    _________    _____________________

    {'Rocket Bottom'                                            }           0                   0      
    {'Thrust Plate'                                             }     0.18574           0.0026316      
    {'Aluminum Aft Centering 54mm'                              }     0.14209            0.018919      
    {'Fins'                                                     }      0.1121            0.085909      
    {'Fins CP'                                                  }           0               0.113      
    {'K695R'                                                    }       0.599             0.16236      
    {'Aluminum Forward Centering 54mm'                          }     0.14209             0.17132      
    {'Motor Section'                                            }     0.52937             0.29346      
    {'Forward Centering Ring'                                   }    0.092871             0.36014      
    {'Aft Bulkhead'                                             }         0.3             0.57286      
    {'Gantry Section'                                           }     0.23016             0.71256      
    {'Gantry'                                                   }       1.134             0.71256      
    {'Central Rod'                                              }    0.023915             0.71256      
    {'Forward Bulkhead'                                         }         0.3             0.85226      
    {'Recovery Section'                                         }    0.092064             0.89036      
    {'Recovery'                                                 }      3.1751             0.92846      
    {'Light HP Parachute [Cd 2.2 (7.3 oz) 24.30 in^3]'          }     0.20695              1.0301      
    {'Nose Cone'                                                }     0.24072              1.0942      
    {'Compact Elliptical Parachute [Cd 1.55 (1.16 oz) 6.4 in^3)'}    0.032885              1.1063      
    {'Nosecone CP'                                              }           0               1.159      
    {'Rocket Tip'                                               }           0                1.35      

</pre>
<h2 id="21">Axial Loads Table Setup</h2>
<pre class="codeinput"><span class="comment">% Grabbing Basic Info Table Size</span>
sz_T = size(BasicInfo);

<span class="comment">% Adding four extra columns to column size #</span>
sz_T(1,2) = sz_T(1,2) + 5;

<span class="comment">% Axial Table Column Names</span>
axialload_columnNames = [BasicInfo.Properties.VariableNames{1} <span class="keyword">...</span>
    BasicInfo.Properties.VariableNames{2} <span class="keyword">...</span>
    BasicInfo.Properties.VariableNames{3}<span class="keyword">...</span>
    <span class="string">"Axial Inertial Load (N)"</span> <span class="string">"Axial Air Load (N)"</span> <span class="string">"Thrust (N)"</span><span class="keyword">...</span>
    <span class="string">"Combined Load"</span> <span class="string">"Running Axial Load (N)"</span>];

<span class="comment">% Axial Table Creation</span>
AxialLoads = table(Size=sz_T,VariableTypes=[<span class="string">"string"</span> <span class="string">"double"</span> <span class="string">"double"</span><span class="keyword">...</span>
    <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span>] <span class="keyword">...</span>
    ,VariableNames=axialload_columnNames);

<span class="comment">% Inserting table Basic Info into AxialLoad</span>
AxialLoads(:,1:3) = BasicInfo(:,1:3);

<span class="comment">% Adding an extra row for Thrust Force Application. Assumed to be acting</span>
<span class="comment">% on forward end of motor / aft end of a motor bulkhead.</span>

AxialLoadsaddition = {<span class="string">"Motor Thrust"</span> 0 0 0 0 0 0 0};

AxialLoads(end + 1,:) = AxialLoadsaddition;

<span class="comment">% Inserting Calculated Axial Aerodynamic Forces</span>
AxialLoads{AxialLoads.Component == <span class="string">'Nosecone CP'</span>,<span class="string">"Axial Air Load (N)"</span>} <span class="keyword">...</span>
    = Nosecone_D;

AxialLoads{AxialLoads.Component == <span class="string">'Fins CP'</span>,<span class="string">"Axial Air Load (N)"</span>} <span class="keyword">...</span>
    = Fins_D;

AxialLoads{AxialLoads.Component == <span class="string">'Gantry Section'</span>,<span class="string">"Axial Air Load (N)"</span><span class="keyword">...</span>
    } = GantrySection_D;

AxialLoads{AxialLoads.Component == <span class="string">'Motor Section'</span>,<span class="string">"Axial Air Load (N)"</span><span class="keyword">...</span>
    } = MotorSection_D;

<span class="comment">% Sorting Force Application column from least to greatest</span>
<span class="comment">% (Rocket Bottom to Rocket Tip)</span>
AxialLoads = sortrows(AxialLoads,<span class="string">"Force Application (m)"</span>,<span class="string">"ascend"</span>);
</pre>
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
<img src="OpenRocketSimulationCalcs_eq16675476751245057247.png" alt="$$F_{x,combined} = F_{x,aero} + F_{x,inertial} - T$$" style="width:221px;height:15px;" /></p>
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
<h2 id="27">Shear and Bending Loads Table Setup</h2>
<pre class="codeinput"><span class="comment">% Shear Bending Table Column Names</span>
shearbendingloads_columnNames = [BasicInfo.Properties.VariableNames{1}<span class="keyword">...</span>
    BasicInfo.Properties.VariableNames{2} <span class="keyword">...</span>
    BasicInfo.Properties.VariableNames{3}<span class="keyword">...</span>
    <span class="string">"Normal Inertial Load (N)"</span> <span class="string">"Rotational Inertial Load (N)"</span><span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span> <span class="string">"Combined Load"</span> <span class="string">"Total Shear Load (N)"</span> <span class="keyword">...</span>
    <span class="string">"Bending Moment (N m)"</span>];

<span class="comment">% Shear Bending Table Creation</span>
ShearBendingLoads = table(Size=[sz_T(1),9],<span class="keyword">...</span>
    VariableTypes= [<span class="string">"string"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="keyword">...</span>
    <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> <span class="string">"double"</span> ],<span class="keyword">...</span>
    VariableNames=shearbendingloads_columnNames);

<span class="comment">% Inserting table T into ShearBendingLoads</span>
ShearBendingLoads(:,1:3) = BasicInfo(:,1:3);

<span class="comment">% Inserting Calculated Normal Air Loads</span>
ShearBendingLoads{ShearBendingLoads.Component == <span class="string">'Nosecone CP'</span>,<span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span>} = Nosecone_N;

ShearBendingLoads{ShearBendingLoads.Component == <span class="string">'Fins CP'</span>,<span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span>} = Fins_N;

ShearBendingLoads{ShearBendingLoads.Component == <span class="string">'Gantry Section'</span>,<span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span>} = GantrySection_N;

ShearBendingLoads{ShearBendingLoads.Component == <span class="string">'Motor Section'</span>,<span class="keyword">...</span>
    <span class="string">"Normal Air Load (N)"</span>} = MotorSection_N;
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
<h2 id="37">Plotting</h2>
<p>Plots for Axial, Shear, and Bending Loads.</p>
<pre class="codeinput"><span class="comment">% Axial Loads</span>
figure(Name=<span class="string">"Axial Load Diagram"</span>)
stairs(AxialLoads,<span class="string">"Force Application (m)"</span>,<span class="string">"Running Axial Load (N)"</span>,<span class="keyword">...</span>
    <span class="string">"LineWidth"</span>,1,<span class="string">"Marker"</span>,<span class="string">'*'</span>,<span class="string">"Color"</span>,<span class="string">'k'</span>)
xlabel(<span class="string">'Distance from Rocket Bottom (m)'</span>)
title(<span class="string">'Axial Loads'</span>)
yline(0)
xline(0)
grid <span class="string">on</span>

<span class="comment">% Shear Loads</span>
figure(Name=<span class="string">"Shear Diagram"</span>)
stairs(ShearBendingLoads,<span class="string">"Force Application (m)"</span>,<span class="string">"Total Shear Load (N)"</span>,<span class="keyword">...</span>
    <span class="string">"LineWidth"</span>,1,<span class="string">"Marker"</span>,<span class="string">"*"</span>,<span class="string">"Color"</span>,<span class="string">'r'</span>)
xlabel(<span class="string">'Distance from Rocket Bottom (m)'</span>)
title(<span class="string">'Shear Loads'</span>)
yline(0)
xline(0)
grid <span class="string">on</span>

<span class="comment">% Bending Moments</span>
figure(Name=<span class="string">"Bending Moment Diagram"</span>)
plot(ShearBendingLoads,<span class="string">"Force Application (m)"</span>,<span class="string">"Bending Moment (N m)"</span>,<span class="keyword">...</span>
    <span class="string">"LineWidth"</span>,1,<span class="string">"Marker"</span>,<span class="string">"*"</span>,<span class="string">"Color"</span>,<span class="string">'b'</span>)
xlabel(<span class="string">'Distance from Rocket Bottom (m)'</span>)
title(<span class="string">'Bending Moment Loads'</span>)
yline(0)
xline(0)
grid <span class="string">on</span>
</pre>
<img vspace="5" hspace="5" src="OpenRocketSimulationCalcs_01.png" alt="" /> <img vspace="5" hspace="5" src="OpenRocketSimulationCalcs_02.png" alt="" /> <img vspace="5" hspace="5" src="OpenRocketSimulationCalcs_03.png" alt="" /> <h2 id="38">Center Rod Sizing</h2>
<h2 id="39">Minimum Center Rod Sizing</h2>
<pre class="codeinput"><span class="comment">% Axial Force (N) at location</span>
P = abs(AxialLoads{AxialLoads.Component == <span class="string">'Central Rod'</span>, <span class="keyword">...</span>
<span class="string">"Running Axial Load (N)"</span>});

<span class="comment">% Bending Moment (N m) at location</span>
M = abs(ShearBendingLoads{ShearBendingLoads.Component == <span class="string">'Central Rod'</span>,<span class="keyword">...</span>
    <span class="string">"Bending Moment (N m)"</span>});

<span class="comment">% Material Yield Stress (Pa)</span>
<span class="comment">% Aluminum 6061-T6</span>
o = 240E6;

<span class="comment">% Polynomial Coefficients</span>

a = (pi*o)/4;
b = 0;
c = -P;
d = -8*M;

poly = [a b c d];

<span class="comment">% Solving for Polynomial Roots</span>
<span class="comment">% Finds Minimum Diameter for stress at material's yield strength(m)</span>
sol = roots(poly); <span class="comment">% m</span>

<span class="comment">% Removing Imaginary Numbers</span>
D = sol(sol==real(sol));


<span class="comment">% Removing Negative Numbers</span>
D = num2cell(D);
D = cellfun(@(v) v(v &gt;= 0), D, <span class="string">'UniformOutput'</span>, false);
D = cell2mat(D);

<span class="comment">% Meters to Inches Conversion</span>
D_i = D * 39.37008;

<span class="comment">% Total Axial Stress (Pa)</span>
Stress = ((4*P)/(pi*D^2)) + ((32*M)/(pi*D^3));

<span class="comment">% Pascals to psi</span>
Stress_i = Stress * 0.0001450377;
fprintf(<span class="string">"Minimum diameter for an Aluminum 6061-T6 center rod "</span> + <span class="keyword">...</span>
    <span class="string">"for a FS = 1: %.4f m (%.4f in.)\n"</span>,D,D_i);
</pre>
<pre class="codeoutput">Minimum diameter for an Aluminum 6061-T6 center rod for a FS = 1: 0.0031 m (0.1219 in.)
</pre>
<h2 id="40">Factor of Safety vs Rod Diameter plot</h2>
<pre class="codeinput"><span class="comment">% Diameter interval of 1/8" to 1" , 1/8" steps</span>
dia = 0.125:0.125:1;

<span class="comment">% dia in Metric units</span>
dia_m = dia./39.37008;
<span class="comment">% Axial Stress</span>
<span class="comment">%Conversion of P and M from metric to imperial units</span>

S = ((4*P)./(pi.*(dia_m).^2)) + ((32*M)./(pi.*(dia_m).^3));

<span class="comment">% Factor of Safety</span>

FS = o./S;

figure(Name=<span class="string">"Factor of Safety vs. Rod Diameter"</span>)
plot(dia,FS,<span class="string">'Marker'</span>,<span class="string">'o'</span>)
ylabel(<span class="string">'Factor of Safety'</span>);
xlabel(<span class="string">'Diameter (in)'</span>);
set(gca,<span class="string">'xtick'</span>,0.125:0.125:1)
title(<span class="string">'Factor of Safety vs. Rod Diameter'</span>)
grid <span class="string">on</span>
</pre>
<img vspace="5" hspace="5" src="OpenRocketSimulationCalcs_04.png" alt="" /> <p class="footer">
<br />
<a href="https://www.mathworks.com/products/matlab/">Published with MATLAB® R2026b</a>
<br />
</p>
</div>
<!--
##### SOURCE BEGIN #####
clc
clear
%% OpenRocket Rocket Load Calculation MATLAB Script
%% Script Description
% Grabs data from OpenRocket to find the aerodynamic forces acting on the
% body. Utilizing this, along side with data on each of the components,
% such as mass, CG and CP locations, the script finds and plots the axial,
% shear and bending moment loads at a certain points of interest during
% flight.
%
% *Assumptions:*
%
% * Only for times between Launch and Recovery Deployment
% * 2-Dimensional Analysis
% * Treats forces as acting on points, i.e. center of gravity (CG) for
% inertial loads or center of pressure (CP) for aerodynamic loads.
% * Rocket is treated as a free-free beam 


%% Script Requirements
% Currently requires four data imports from OpenRocket.
%%
% *Set OpenRocket units to base metric units* 
% 
% <<Units.PNG>>
% 
% 1. *"ORSimu" is a Simulation .csv Export using base metric units with
% additional custom expressions "Dynamic Pressure" and "Q * AoA" included.* 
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
% 2. *"ORCompAoA is a Component Analysis .csv Export of Variables "CP",
% "C_Na", "Total C_D" with body components selected. X axis is configured
% to "Angle of Attack" with Minimum set to "0.00" , Maximum set to "3.14",
% and Step size set to "0.01" rad.*
%
% 
% <<CompM.PNG>>
% 
%
% 3. *"ORCompM is a Component Analysis .csv export of variables "CP",
% "C_Na", "Total C_D" with body components selected. X axis is configured
% to "Mach Number" with Minimum set to "0.00", Maximum set to "3.000", and
% Step size set to "0.001".*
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
ORSimu = readtable("ORSimu_K695.csv", ...
    VariableNamingRule="preserve");
ORCompAoA = readtable("ORCompAoA_K695.csv", ...
    VariableNamingRule="preserve");
ORCompM = readtable("ORCompM_K695.csv", ...
    VariableNamingRule="preserve");
ORComp = readtable("ORComp_K695.xlsx", ...
    VariableNamingRule="preserve");

% Removing NaN rows from Simulation Data
ORSimu = rmmissing(ORSimu);

%% Rocket Image from OpenRocket
%
% <<OR_rocket.png>>
%
%% Rocket Parameters User Input
% Script currently requires the below variables to be manually inputted in
% order to function.

% Length of rocket (m)
L_rocket = 1.35;

% Length of Motor (m)
L_motor = 0.41;

% Motor Name
Name_motor = "K695R";

%% Find Angular Acceleration around Pitch Axis

% Grab Moment of Inertia around Pitch Axis
momentOfInertia = ORSimu{:,"Longitudinal moment of inertia (kg·m²)"};

% Compute aerodynamic pitching moment coefficient
pitchMomentCoefficient = ORSimu{:,"Pitch moment coefficient (​)"};
dynamicPressure = ORSimu{:,"Dynamic Pressure (Pa)"};
referenceLength = ORSimu{:,"Reference length (m)"};
referenceArea = ORSimu{:,"Reference area (m²)"};

aerodynamicMoment = pitchMomentCoefficient .* dynamicPressure .* ...
    referenceLength .* referenceArea;

% Compute angular acceleration from the pitching moment and inertia
R = aerodynamicMoment ./ momentOfInertia;


%% Loading at a Row Index
% Finds a row index in ORSimu table.Then finds Mach # and 
% Angle of Attack at that corresponding row index.

% *Uncomment to find row index at some max parameter value. Such as 
% "Total acceleration (m/s²)", "Dynamic Pressure (Pa)", or "Q * AoA (Pa)"
[Value, rowindex] = maxk(ORSimu.("Q * AoA (Pa)"),1);


% Uncomment to manually set row index
% rowindex = 328;

% Mach # at row index

Mach = ORSimu.("Mach number (​)")(rowindex);

% Mach Numbers in ORCompM table go from 0 to 3.00 in steps of 0.001.
% To find the row index for a mach number then, index = (Mach# * 1000) + 1

M_index = int16((Mach * 1000) + 1);

% Angle of Attack at row index
AoA = ORSimu.("Angle of attack (rad)")(rowindex);

% Angle of Attack (rad) in ORCompAoA table go from 0 to 3.14 in steps
% of 0.01. To find the row index for an angle of attack then, index = 
% (AoA * 100) + 1

AoA_valuerounded = round(AoA,2);
AoA_index = int16((AoA_valuerounded * 100) + 1);


% Dynamic Pressure at max parameter value (Pa)
Q = ORSimu.("Dynamic Pressure (Pa)")(rowindex);

%% Body Aerodynamic Forces
%%
% 
% <<Aerodynamic_Forces.PNG>>
%  
% Image from "Development of an Open Source model rocket simulation
% software" by Sampo Niskanen, pg 15.

%%
% *Body Aligned Normal Forces (N)* 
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

C1 = Q * ORSimu.("Reference area (m²)")(rowindex) *...
    AoA;

Nosecone_N = ORCompAoA.("CNα (Nose Cone) (​)")(AoA_index) * C1;
GantrySection_N = ORCompAoA.("CNα (Gantry Section) (​)")(AoA_index) * C1;
MotorSection_N = ORCompAoA.("CNα (Motor Section) (​)")(AoA_index) * C1;
RecoverySection_N = ORCompAoA.("CNα (Recovery Section) (​)")(AoA_index)* C1;
Fins_N = ORCompAoA.("CNα (Fins) (​)")(AoA_index) * C1;

%% 
% *Body Aligned Axial Drag Forces (N)*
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

C2 = Q * ORSimu.("Reference area (m²)")(rowindex) *...
    cos(AoA);

Nosecone_D = ORCompM.("Total CD (Nose Cone) (​)")(M_index) * C2;
GantrySection_D = ORCompM.("Total CD (Gantry Section) (​)")(M_index) * C2;
MotorSection_D = ORCompM.("Total CD (Motor Section) (​)")(M_index) * C2;
RecoverySection_D = ORCompM.("Total CD (Recovery Section) (​)")(M_index)*C2;
Fins_D = ORCompM.("Total CD (Fins) (​)")(M_index) * C2;

%%
% Make sure to include all rocket body sections when adapting the code for 
% another rocket.

%% Body Components Center of Pressures
% Measured from rocket tip (m) in OpenRocket

% Changes with Angle of Attack in OpenRocket
Nosecone_CP = ORCompAoA.("CP (Nose Cone) (m)")(AoA_index);

% Changes with Mach # in OpenRocket
Fins_CP = ORCompM.("CP (Fins) (m)")(M_index);


% Cylindrical Body Components have a Center of Pressure in the same
% location as their Center of Gravity

%% Basic Info Table

% Table Creation
BasicInfo = table(ORComp{:,"Component"},ORComp{:,"Aggregate Mass (kg)"},...
    ORComp{:,"Aggregate CG Location (m)"}, ...
    VariableNames = ["Component" "Mass (kg)" "Force Application (m)"]);

% First column are all the components of the rocket, second column are the
% aggregate masses of each component. Third column are the center of
% gravity of each component, these are the locations where inertial
% loads will act.


% Adding Center of Pressure of Nosecone and Fins to table as separate
% components. Then adding rocket tip and bottom locations.

tabledataaddtion = {'Rocket Tip' 0 0; 'Nosecone CP' 0 Nosecone_CP;...
    'Fins CP' 0 Fins_CP; 'Rocket Bottom' 0 L_rocket};

BasicInfo(end+1,:) = tabledataaddtion(1,:);
BasicInfo(end+1,:) = tabledataaddtion(2,:);
BasicInfo(end+1,:) = tabledataaddtion(3,:);
BasicInfo(end+1,:) = tabledataaddtion(4,:);


% Change measuring from rocket tip to measuring from rocket bottom
BasicInfo{:,"Force Application (m)"} = L_rocket - ...
    BasicInfo{:,"Force Application (m)"};

% Correcting Motor CG using change in overall rocket CG from t = 0
% to t = max parameter value time
CGchange = ORSimu.("CG location (m)")(1) - ...
    ORSimu.("CG location (m)")(rowindex);

% Correcting Motor CG
BasicInfo{BasicInfo.Component == Name_motor,"Force Application (m)"} = ...
    BasicInfo{BasicInfo.Component == Name_motor,"Force Application (m)"}...
    - CGchange;

% Correcting Motor Mass
BasicInfo{BasicInfo.Component == Name_motor,"Mass (kg)"} = ...
    ORSimu.("Motor mass (kg)")(rowindex);

% Sorting Force Application column from least to greatest
% (Rocket Bottom to Rocket Tip)
BasicInfo = sortrows(BasicInfo,"Force Application (m)","ascend");

%% Basic Info Table Print

disp('Basic Info Table')
disp(BasicInfo)

%% Axial Loads Table Setup

% Grabbing Basic Info Table Size
sz_T = size(BasicInfo);

% Adding four extra columns to column size #
sz_T(1,2) = sz_T(1,2) + 5;

% Axial Table Column Names
axialload_columnNames = [BasicInfo.Properties.VariableNames{1} ...
    BasicInfo.Properties.VariableNames{2} ...
    BasicInfo.Properties.VariableNames{3}...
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

AxialLoadsaddition = {"Motor Thrust" 0 0 0 0 0 0 0};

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

% Sorting Force Application column from least to greatest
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


a_x = ((ORSimu.("Thrust (N)")(rowindex)) - ...
    sum(AxialLoads.("Axial Air Load (N)"))) / ...
    ORSimu.("Mass (kg)")(rowindex);

AxialLoads{:,"Axial Inertial Load (N)"} = AxialLoads{:,"Mass (kg)"} * a_x;

% Inserting Thrust at max value into Motor Thrust Component Row
AxialLoads{AxialLoads.Component == "Motor Thrust","Thrust (N)"} = ...
    ORSimu.("Thrust (N)")(rowindex);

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

disp('Axial Loads Table')
disp(AxialLoads(:,["Component" "Mass (kg)" "Force Application (m)" ...
    "Axial Inertial Load (N)" "Axial Air Load (N)"]))
disp('Continued...')
disp(AxialLoads(:,["Component" "Thrust (N)" "Combined Load" ...
    "Running Axial Load (N)"]))

%% Shear and Bending Loads Table Setup

% Shear Bending Table Column Names
shearbendingloads_columnNames = [BasicInfo.Properties.VariableNames{1}...
    BasicInfo.Properties.VariableNames{2} ...
    BasicInfo.Properties.VariableNames{3}...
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
    ORSimu.("Mass (kg)")(rowindex);

%%
% $$F_{y,inertial} = a_y*m_i$$
%
ShearBendingLoads{:,"Normal Inertial Load (N)"} = ...
    ShearBendingLoads{:,"Mass (kg)"} * a_y;

%%
% *Calculating Rotational Inertial Load* 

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

% Rocket CG Location Measured from bottom of rocket
Rocket_CG = L_rocket - ORSimu.("CG location (m)")(rowindex);

ShearBendingLoads{:,"Rotational Inertial Load (N)"} = ...
    -ShearBendingLoads{:,"Mass (kg)"} * ...
    R(rowindex) .* ...
    (ShearBendingLoads{:,"Force Application (m)"} - Rocket_CG);
  
%%
% *Calculating Combined Loads* 
%
% Adds the forces acting in the same location
% 
% $$F_{y,combined} = F_{y,aero} - F_{y,inertial} - F_R$$
% 
% Inertial forces oppose aerodynamic forces, while rotational inertial 
% forces direction depends on the direction of angular acceleration

ShearBendingLoads{:,"Combined Load"} = ShearBendingLoads...
    {:,"Normal Air Load (N)"} - ShearBendingLoads...
    {:,"Normal Inertial Load (N)"} - ShearBendingLoads...
    {:,"Rotational Inertial Load (N)"};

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

ShearBendingLoads{:,"Bending Moment (N m)"} = ...
cumtrapz(ShearBendingLoads{:,"Force Application (m)"}, ...
ShearBendingLoads{:,"Total Shear Load (N)"});

%% Shear & Bending Moments Loads Table Print 

disp('Shear & Bending Moments Loads Table')
disp(ShearBendingLoads(:,["Component" "Mass (kg)" ...
    "Force Application (m)" "Normal Inertial Load (N)"]))
disp('Continued...')
disp(ShearBendingLoads(:,["Component" "Rotational Inertial Load (N)" ...
    "Normal Air Load (N)" "Combined Load"]))
disp('Continued...')
disp(ShearBendingLoads(:,["Component" "Total Shear Load (N)" ...
    "Bending Moment (N m)"]))

%% Plotting
% Plots for Axial, Shear, and Bending Loads. 

% Axial Loads 
figure(Name="Axial Load Diagram")
stairs(AxialLoads,"Force Application (m)","Running Axial Load (N)",...
    "LineWidth",1,"Marker",'*',"Color",'k')
xlabel('Distance from Rocket Bottom (m)')
title('Axial Loads')
yline(0)
xline(0)
grid on

% Shear Loads
figure(Name="Shear Diagram")
stairs(ShearBendingLoads,"Force Application (m)","Total Shear Load (N)",...
    "LineWidth",1,"Marker","*","Color",'r')
xlabel('Distance from Rocket Bottom (m)')
title('Shear Loads')
yline(0)
xline(0)
grid on

% Bending Moments
figure(Name="Bending Moment Diagram")
plot(ShearBendingLoads,"Force Application (m)","Bending Moment (N m)",...
    "LineWidth",1,"Marker","*","Color",'b')
xlabel('Distance from Rocket Bottom (m)')
title('Bending Moment Loads')
yline(0)
xline(0)
grid on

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

% Total Axial Stress (Pa)
Stress = ((4*P)/(pi*D^2)) + ((32*M)/(pi*D^3)); 

% Pascals to psi
Stress_i = Stress * 0.0001450377;
fprintf("Minimum diameter for an Aluminum 6061-T6 center rod " + ...
    "for a FS = 1: %.4f m (%.4f in.)\n",D,D_i);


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

figure(Name="Factor of Safety vs. Rod Diameter")
plot(dia,FS,'Marker','o')
ylabel('Factor of Safety');
xlabel('Diameter (in)');
set(gca,'xtick',0.125:0.125:1)
title('Factor of Safety vs. Rod Diameter')
grid on




##### SOURCE END #####
-->


</body></html>
