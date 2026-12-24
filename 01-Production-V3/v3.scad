gauge=false;
// SV06 test pair. View from front with screw eyes above LEDs.
// Z positive toward viewer. Print rear face on bed.
$fn=64;
screw=3.6;
lens=5.65;
drop=14;
depth=5;
yaw=24;
down=25;
tab=2;
module pad(x,y,r,h) {translate([x,y,0]) cylinder(r=r,h=h);}
// Rear entry relief, flat bearing face under head
module clearance(d){
 translate([0,0,-1]) cylinder(d=d,h=depth+2);
 translate([0,0,-0.01]) cylinder(d1=d+0.62,d2=d,h=0.31);
}
module right(){
  dx=depth*tan(yaw);
  dy=depth*tan(down)/cos(yaw);
  assert(drop-dy>8);
  difference(){
    union(){
      hull(){pad(0,0,3.6,tab);pad(1.2,0,3.6,tab);pad(0,-drop,4.6,tab);}
      hull(){pad(0,-drop,4.6,depth);pad(dx,-drop+dy,4.6,depth);}
    }
    clearance(screw);
    translate([0,-drop,0]) rotate([0,yaw,0]) rotate([-down,0,0])
      cylinder(d=lens,h=40,center=true);
  }
}
if(gauge) difference(){
 cube([27,9,tab]);
 for(i=[0:2]) translate([4.5+9*i,4.5,0]) clearance(3.4+i*0.2);
 translate([0,0,-1]) cylinder(r=2,h=4);
} else {
translate([12,0,0]) right();
translate([-12,0,0]) mirror([1,0,0]) right();

}
