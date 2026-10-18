## Contents


# OpenRocket Rocket Load Calculation MATLAB Script
## Script Description
Grabs data from OpenRocket to find the aerodynamic forces acting on the body. Utilizing this, along side with data on each of the components, such as mass, CG and CP locations, the script finds and plots the axial, shear and bending moment loads at a certain points of interest during flight.

**Assumptions:**
* Only for times between Launch and Recovery Deployment
* 2-Dimensional Analysis
* Treats forces as acting on points, i.e. center of gravity (CG) for inertial loads or center of pressure (CP) for aerodynamic loads.
* Rocket is treated as a free-free beam

## Script Requirements
Currently requires four data imports from OpenRocket.\
**Set OpenRocket units to base metric units**
<p>
<img width="333" height="307" alt="Units" src="https://github.com/user-attachments/assets/59230c6d-d11a-44df-bb2d-3504fddfe22c" /> 
</p>
1. "ORSimu" is a Simulation .csv Export using base metric units with additional custom expressions "Dynamic Pressure" and "Q * AoA" included.
<p>
<img width="302" height="155" alt="Expression1" src="https://github.com/user-attachments/assets/b3021bbf-e647-4100-9e7c-c14ffee5cccf" /> 
</p>
<p>
<img width="300" height="154" alt="Expression2" src="https://github.com/user-attachments/assets/41fa97c0-382d-4b77-a58c-fe452fdb3451" /> 
</p>
<p>
<img width="476" height="352" alt="SimuExport" src="https://github.com/user-attachments/assets/0cd49c06-bc96-4e91-8325-13a200ca09d6" /> 
</p>
2. "ORCompAoA" is a Component Analysis .csv Export of Variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Angle of Attack" with Minimum set to "0.00" , Maximum set to "3.14", and Step size set to "0.01" rad.
<p>
<img width="471" height="321" alt="CompAoA" src="https://github.com/user-attachments/assets/c2b5de21-59b1-479f-b297-ca49a254dd8b" /> 
</p>
3. "ORCompM" is a Component Analysis .csv export of variables "CP", "C_Na", "Total C_D" with body components selected. X axis is configured to "Mach Number" with Minimum set to "0.00", Maximum set to "3.000", and Step size set to "0.001".
<p>
<img width="470" height="320" alt="CompM" src="https://github.com/user-attachments/assets/33a43317-8a05-4fb1-9971-6ab8bdaaf8c1" /> 
</p>
4. "ORComp" is a spreadsheet copying "Component", "Aggregate Mass (kg), "Aggregate CG Location (m)" columns from the Stability tab in the Component Analysis Window. Exclude "Total Rocket" row
<p>
<img width="470" height="320" alt="Comp" src="https://github.com/user-attachments/assets/9612ba7c-864d-4ebb-a3fa-e8bb5cde611b" /> 
</p>
<p>
<img width="476" height="279" alt="CompExcel" src="https://github.com/user-attachments/assets/b05fe8c7-7528-4a8a-b3e2-706418fb7026" /> 
</p>

## Example Rocket from OpenRocket

<p>
<img width="890" height="245" alt="OR_rocket" src="https://github.com/user-attachments/assets/affa0b45-befc-40ff-a6be-423df68b88a3" /> 
</p>

## Rocket Parameters User Input

Script currently requires the below variables to be manually inputted in order to function.\
Make sure to change these in the code:

<pre class="codeinput"><span class="comment">% Length of rocket (m)</span>
L_rocket = 1.35;

<span class="comment">% Length of Motor (m)</span>
L_motor = 0.41;

<span class="comment">% Motor Name</span>
Name_motor = <span class="string">"K695R"</span>;
</pre>

# Equations Used
## Body Aerodynamic Forces
<p>
<img width="521" height="363" alt="Aerodynamic_Forces" src="https://github.com/user-attachments/assets/4ce18641-0f3c-451c-8395-7e8b05982c86" /> 
</p>
Image from "Development of an Open Source model rocket simulation software" by Sampo Niskanen, pg 15.

### Equations Used to Find Body Axis Aligned Aerodynamic Forces

**Body Aligned Normal Forces (N)**\
$$N = C_{N\alpha} * \alpha * q * A_{ref}$$

Where:\
$C_{N\alpha}$  = Coefficient of normal force per angle of attack ($frac{1}{rad}$)\
$\alpha$  = Angle of attack (rad)\
$q$  = Dynamic pressure (Pa)\
$A_{ref}$  = Rocket reference area (m)

**Body Aligned Axial Drag Forces (N)**\
$$D_A = C_D * q * A_{ref} * \cos{\alpha}$$

Where:\
$C_D$  = Coefficient of drag ()\
$\alpha$  = Angle of attack (rad)\
$q$  = Dynamic pressure (Pa)\
$A_{ref}$  = Rocket reference area (m)

## Axial Loads Table Calculations

Calculating Axial Inertial Load

**Axial Acceleration**\
$$
Where:

