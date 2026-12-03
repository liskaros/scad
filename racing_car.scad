use <vehicle_parts.scad>
use <racing_car_body.scad>
use <spoiler.scad>

$fa = 1;
$fs = 0.4;

track = 40;

module racing_car() {
    racing_car_body();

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

    translate([35, 0, 10])
        spoiler();
}

for (i = [0 : 7]) {
    x_pos = (i % 2 == 0) ? -20 : 20;
    y_pos = i * 45;
    
    translate([x_pos, y_pos, 0])
        racing_car();
}