# PMSM + Inverter + FOC Motor Drive (MATLAB/Simulink, Simscape Electrical)

Model-in-the-loop simulation of a surface-mounted PMSM (4 pole pairs) driven by a 24 V average-value three-phase inverter, with cascaded field-oriented control.

## What it does
- Plant: Simscape Electrical PMSM, average-value inverter, battery, mechanical load and sensors
- FOC: Clarke/Park transforms, d-q current PI loops (pole-zero cancellation tuning, wc = 2000 rad/s)
- Output limits ±12 V with clamping anti-windup, back-EMF feedforward and d-q decoupling
- Outer speed PI loop with ±1 A current limit

## Results
- Current loop: id = 0 A, iq tracks 1 A reference exactly
- Speed loop: settles at 300 rad/s with ~2 % overshoot
- Load step (-0.5*Kt N.m at 0.25 s): speed dips to ~279 rad/s and recovers to 300; iq settles at 0.52 A

![Model](1_model.png)
![d-q currents](i.png)
![Phase currents](3%20phases%20i.png)
![Motor speed](omega%20motor.png)

## How to run
1. Open MATLAB (R2026b, Simulink + Simscape Electrical)
2. Run `pmsm_params.m`
3. Open and run `pmsm_plant.slx`
