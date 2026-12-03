use <vehicle_parts.scad>
use <racing_car_body.scad>
use <spoiler.scad>

$fa = 6;
$fs = 1;

track = 40;

team_colors = ["red", "darkblue", "silver", "orange", "forestgreen", "deepskyblue", "gold", "purple"];
driver_numbers = ["16", "1", "63", "4", "14", "23", "55", "44"];

module front_wing() {
    translate([-42, 0, 2])
        cube([8, 44, 1.5], center=true);
    
    translate([-39, 0, 3.5])
        rotate([0, -15, 0])
            cube([5, 42, 1.2], center=true);
            
    translate([-41, -22, 4])
        cube([10, 1.5, 6], center=true);
    translate([-41, 22, 4])
        cube([10, 1.5, 6], center=true);
        
    translate([-35, -3, 4])
        cube([8, 1.5, 4], center=true);
    translate([-35, 3, 4])
        cube([8, 1.5, 4], center=true);
}

module racing_car(car_color = "red", car_number = "1") {
    color(car_color)
        render() {
            racing_car_body();
            front_wing();
            translate([35, 0, 10])
                spoiler();
            translate([8, 0, 12])
                cube([5, 3, 6], center=true);
        }

    color("white")
        render() {
            translate([2, 0, 11])
                sphere(r=3.5, $fn=20);
            translate([-20, 0, 9.5])
                rotate([0, 0, -90])
                    linear_extrude(height = 1)
                        text(car_number, size = 6, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }

    color("dimgray")
        render() {
            translate([-25, -track/2, 4])
                simple_wheel();
            translate([-25, track/2, 4])
                simple_wheel();
            translate([-25, 0, 4])
                axle(track=track);

            translate([28, -track/2, 4])
                simple_wheel();
            translate([28, track/2, 4])
                simple_wheel();
            translate([28, 0, 4])
                axle(track=track);
        }
}
union(){
    for (i = [0 : 2]) {
        x_pos = (i % 2 == 0) ? -20 : 20;
        y_pos = i * 45;
        
        translate([x_pos, y_pos-45, 0])
            racing_car(team_colors[i], driver_numbers[i]);
    }
     translate([0,0, -6])cube([110,150,0.6],center = true);
}