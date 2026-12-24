gauge=false;
// SV06 test pair. View from front with screw eyes above LEDs.
// Z positive toward viewer. Rear bosses point toward extruder. Support raised rear flats when printing.
$fn=64;
screw=3.6;
lens=5.65;
drop=14;
depth=5;
yaw=24;
down=25;
tab=2;
boss_d=5.5; // trial OD, verify against lower recess
rim=1.2;
module pad(x,y,r,h) {translate([x,y,0]) cylinder(r=r,h=h);}
// Rear entry relief, flat bearing face under head
module clearance(d){
 translate([0,0,-rim-1]) cylinder(d=d,h=depth+rim+2);
 translate([0,0,-rim-0.01]) cylinder(d1=d+0.62,d2=d,h=0.31);
}
module boss(od){
 translate([0,0,-rim]) cylinder(d1=od-0.4,d2=od,h=0.2);
 translate([0,0,-rim+0.19]) cylinder(d=od,h=rim-0.18);
}
module right(){
  dx=depth*tan(yaw);
  dy=depth*tan(down)/cos(yaw);
  assert(drop-dy>8);
  difference(){
    union(){
      boss(boss_d);
      hull(){pad(0,0,3.6,tab);pad(1.2,0,3.6,tab);pad(0,-drop,4.6,tab);}
      hull(){pad(0,-drop,4.6,depth);pad(dx,-drop+dy,4.6,depth);}
    }
    clearance(screw);

    translate([0,-drop,0]) rotate([0,yaw,0]) rotate([-down,0,0])
      cylinder(d=lens,h=40,center=true);
  }
}
// Separate test pieces, one to three dimples for increasing OD.
if(gauge) {
 for(i=[0:2]) translate([12*i,0,0]) rotate([180,0,0]) translate([0,0,-tab]) difference(){
  union(){pad(0,0,4,tab);translate([-4,-12,0]) cube([8,12,tab]);boss(5.3+i*0.2);}
  clearance(screw);
  for(j=[0:i]) translate([0,-6-j*2,-0.1]) cylinder(d=1.3,h=tab+1);
 }
} else translate([0,0,rim]){
 translate([12,0,0]) right();
 translate([-12,0,0]) mirror([1,0,0]) right();
}
