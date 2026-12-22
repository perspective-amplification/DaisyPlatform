use <threadlib/threadlib.scad>

$fn=120;
nutWidth=2.2/cos(180/6);
so_height=11;
thickness=3.6;
recess=4;
base_width=47;
base_height=71;
cutout_width=28;
cutout_height=10;
offset=0;
base_overlap=0;
border=10;
disp_h=61.3;
disp_w=44;
fillet=6.35;
board_h=72;
board_w=48;

//hole();
//bezel();
//carriage();
//bezel_shaper();
standoff();

module bezel() {
    difference() {
        bezel_shaper();
        
        translate([border,border,0])
            cube([disp_w,disp_h,thickness+recess]);
            
        translate([(disp_w-cutout_width)/2+border,border-4,0])
            cube([cutout_width,4,1.8+recess]);
            
        translate([disp_w/2+border-18.95,border-2.2,thickness-1+recess])
            hole();
        translate([disp_w/2+border+18.95,border-2.2,thickness-1+recess])
            hole();
        translate([disp_w/2+border-18.95,disp_h+border+2.6,thickness-1+recess])
            hole();
        translate([disp_w/2+border+18.95,disp_h+border+2.6,thickness-1+recess])
            hole();
    }
}

module bezel_shaper() {
    difference() {
        translate([0,0,0])
            hull() {
                translate([fillet/2,fillet/2,0])
                    cylinder(d=fillet,h=thickness+recess);
                translate([disp_w+2*border-fillet/2,fillet/2,0])
                    cylinder(d=fillet,h=thickness+recess);
                translate([fillet/2,disp_h+2*border-fillet/2,0])
                    cylinder(d=fillet,h=thickness+recess);
                translate([disp_w+2*border-fillet/2,disp_h+2*border-fillet/2,0])
                    cylinder(d=fillet,h=thickness+recess);
            }
        translate([border-(board_w-disp_w)/2,border-(board_h-disp_h)/2,0])
            cube([board_w,board_h,recess]);
    }
}

module hole() {
    rotate([180,0,0])
        scale([1.3,1.3,1.1]) tap("M2", turns=12);
}

module base() {
    translate([-18.85,0,0]) standoff();
    translate([18.85,0,0]) standoff();
    translate([-18.95,65.8,0]) standoff();
    translate([18.95,65.8,0]) standoff();
    bezel();
}

module standoff() {
    difference() {
        cylinder(so_height,nutWidth,nutWidth,$fn=6);
        scale([1.25,1.25,1]) tap("M2", turns=12);
    }
    translate([0,0,so_height-0.5])
        bolt("M2", turns=8);
}