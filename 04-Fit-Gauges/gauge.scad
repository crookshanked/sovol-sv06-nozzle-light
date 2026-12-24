// Same angle, thickness and print orientation as shallow.scad
$fn=64;
difference(){
 cube([39,16,5]);
 for(k=[0:2]) translate([5+13*k,6,0]) rotate([0,24,0]) rotate([-25,0,0])
 cylinder(d=5.35+.15*k,h=30,center=true);
 translate([0,0,-1]) cylinder(r=2,h=7);
}
