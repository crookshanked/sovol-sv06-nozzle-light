# SV06 split nozzle light

## 01   Production V3
Print v3.stl once for both hands. The matching OpenSCAD source is standalone. This is the version tested on the SV06 with a Nautilus V4 duct and PTFE filament guide. Print flat as supplied. Suggested starting settings are 0.16 mm layers, four walls and solid infill.

Fit the 2 mm tabs under the lower faceplate screws. The flat rear faces meet the extruder. Insert each 5 mm LED dome first from the front. The 5.65 mm bores aim 24 degrees inward and 25 degrees down. Check wheel rotation, probe, duct and bed clearance before use.

The installed fully threaded hex-drive screws were estimated at 18 mm under the head. Length and thread spec remain unverified. Match the original thread and check engagement. Screws should pass freely through the 3.6 mm printed holes.

## 02   Diagrams
Follow the inline wiring diagram for the installed build. Use one 100 ohm resistor per white LED on the short leg. Insulate each joint separately and secure the leads clear of the wheel and filament. Verify polarity on the printer before connecting. Both LEDs run together on 5 V.

## 03   Rear inset test only
Start with boss-test.stl. One, two and three small holes identify 5.3, 5.5 and 5.7 mm outer diameters respectively. All project 1.2 mm into the faceplate recess. Check that the tab seats flat without forcing it. If all stand proud, check recess depth.
rear-boss.stl uses 5.5 mm. Adjust boss_d and rim in rear-boss.scad if needed and render again. The raised rings face the extruder. Support the elevated rear flats if printed as exported. Verify fit before use.

## 04   Optional calibration
From the notched end, gauge.stl tests LED bores of 5.35, 5.50 and 5.65 mm. screw-gauge.stl tests 3.4, 3.6 and 3.8 mm. Set gauge=true in v3.scad to regenerate the screw gauge.

## 05   Earlier references
The V2 section shows the superseded deeper housing. The optional board diagrams and illustrative photo overlay predate the inline build. No resistor carrier is needed for V3.
