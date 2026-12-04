// Higher definition curves
$fs = 0.01;

module roundedcube(size = [1, 1, 1], center = false, radius = 0.5, apply_to = "all") {
	// If single value, convert to [x, y, z] vector
	size = (size[0] == undef) ? [size, size, size] : size;

	translate_min = radius;
	translate_xmax = size[0] - radius;
	translate_ymax = size[1] - radius;
	translate_zmax = size[2] - radius;

	diameter = radius * 2;

	module build_point(type = "sphere", rotate = [0, 0, 0]) {
		if (type == "sphere") {
			sphere(r = radius);
		} else if (type == "cylinder") {
			rotate(a = rotate)
			cylinder(h = diameter, r = radius, center = true);
		}
	}

	obj_translate = (center == false) ?
		[0, 0, 0] : [
			-(size[0] / 2),
			-(size[1] / 2),
			-(size[2] / 2)
		];

	translate(v = obj_translate) {
		hull() {
			for (translate_x = [translate_min, translate_xmax]) {
				x_at = (translate_x == translate_min) ? "min" : "max";
				for (translate_y = [translate_min, translate_ymax]) {
					y_at = (translate_y == translate_min) ? "min" : "max";
					for (translate_z = [translate_min, translate_zmax]) {
						z_at = (translate_z == translate_min) ? "min" : "max";

						translate(v = [translate_x, translate_y, translate_z])
						if (
							(apply_to == "all") ||
							(apply_to == "xmin" && x_at == "min") || (apply_to == "xmax" && x_at == "max") ||
							(apply_to == "ymin" && y_at == "min") || (apply_to == "ymax" && y_at == "max") ||
							(apply_to == "zmin" && z_at == "min") || (apply_to == "zmax" && z_at == "max")
						) {
							build_point("sphere");
						} else {
							rotate = 
								(apply_to == "xmin" || apply_to == "xmax" || apply_to == "x") ? [0, 90, 0] : (
								(apply_to == "ymin" || apply_to == "ymax" || apply_to == "y") ? [90, 90, 0] :
								[0, 0, 0]
							);
							build_point("cylinder", rotate);
						}
					}
				}
			}
		}
	}
}

module prism(l, w, h){
      polyhedron(//pt 0        1        2        3        4        5
              points=[[0,0,0], [l,0,0], [l,w,0], [0,w,0], [0,w,h], [l,w,h]],
              faces=[[0,1,2,3],[5,4,3,2],[0,4,5,1],[0,3,4],[5,2,1]]
              );
    /*   
      // preview unfolded (do not include in your function
      z = 0.08;
      separation = 2;
      border = .2;
      translate([0,w+separation,0])
          cube([l,w,z]);
      translate([0,w+separation+w+border,0])
          cube([l,h,z]);
      translate([0,w+separation+w+border+h+border,0])
          cube([l,sqrt(w*w+h*h),z]);
   
      translate([l+border,w+separation,0])
          polyhedron(//pt 0       1       2        3       4       5
                  points=[[0,0,0],[h,w,0],[0,w,0], [0,0,z],[h,w,z],[0,w,z]],
                  faces=[[0,1,2], [3,5,4], [0,3,4,1], [1,4,5,2], [2,5,3,0]]
                  );
      translate([0-border,w+separation,0])
          polyhedron(//pt 0       1         2        3       4         5
                  points=[[0,0,0],[0-h,w,0],[0,w,0], [0,0,z],[0-h,w,z],[0,w,z]],
                  faces=[[1,0,2],[5,3,4],[0,1,4,3],[1,2,5,4],[2,0,3,5]]
                  );
                  */
}


module pyramid(w, l, h) {
	mw = w/2;
	ml = l/2;
	polyhedron(points = [
		[0,  0,  0],
		[w,  0,  0],
		[0,  l,  0],
		[w,  l,  0],
		[mw, ml, h]
	], triangles = [
		[4, 1, 0],
		[4, 3, 1],
		[4, 2, 3],
		[4, 0, 2],
		//base
		[0, 1, 2],
		[2, 1, 3]
	]);
}



difference(){
    PX=69.4;
    PY=38.6;
    PZ=22.8;
    RR=0.9;
    union()
    {
        
        difference() {
            
            roundedcube([PX,PY,PZ], true, RR,"all");
            translate([0,0,-7.1]){
                //roundedcube([PX-1.2,PY-1.2,34.3], true , RR,"all");
                cube([PX-1.2,PY-1.2,36],center=true);
            }
        }

       TCUB=38.2;
       CW=13;
       CL=7; 
       OFF=2.9;
       difference(){
            union(){
                translate([TCUB,0,-8]){
                    cube([CL,CW,3], center=true );
                }
                translate([TCUB+OFF+0.5, -6.5,-6.5]){
                    rotate([0,0,90]){
                        prism(CW,CL,4.0);
                    }
                }
      
                translate([TCUB-4.8,0,2.0]){
                    cube([1,2,18], center=true );
                }
      
          
          
          
            }
            
            translate([TCUB+1,0,-9]){
                cylinder(16,2.0,2.4,center=true);
            }
        }

        difference(){
            
            union(){
                translate([-TCUB,0,-8]){
                    cube([CL,CW,3], center=true );
                }
                
                translate([-TCUB-OFF-0.5, 6.5,-6.5]){
                    rotate([0,0,-90])
                    {
                        prism(CW,CL,4);
                    }
                }
                
                translate([-TCUB+4.8,0,2.4]){
                    cube([1,2,18], center=true );
                }
            }
           
            translate([-TCUB-1,0,-9]){
                cylinder(15,2.0,2.0,center=true);
            }
        }
        
      /*  
       translate([20,-6,-8]){
            cube([13,1.0,18]);
       }
       translate([20,-18,-8]){
            cube([1,12.0,18]);
       }
        */
       
    }
    
    PL=86;
    Pl=48;
    


    CW=0.9;
    TRX=27.0;
    YTR=11.4;
    CH=CW;
    ANG=45;
    union(){
        translate([TRX,-16,YTR]){
                rotate([ANG,0,0]){
                    cube([7,CH,CW], center=true);
                }
            
        }
        translate([TRX,-13,YTR]){
                rotate([ANG,0,0]){
                    cube([4,CH,CW], center=true);
                }
            
        }
        translate([TRX,-10,YTR]){
            rotate([ANG,0,0]){
                    cube([7,CH,CW], center=true);
                }
            }
        }
       /* 
        translate([0,0,-12.5]){
            cube([150,40,5], center=true);
        }
        */
        
    }

