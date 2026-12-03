$fa = 1;
$fs = 0.4;

module body() {
    translate([0, 0, 4])
        cube([60, 20, 10], center=true);
    translate([5, 0, 12])
        cube([30, 18, 10], center=true);
}

module simple_wheel(wheel_radius=8, wheel_width=4) {
    rotate([90, 0, 0])
        cylinder(h=wheel_width, r=wheel_radius, center=true);
}

module axle(track=30, radius=2) {
    rotate([90, 0, 0])
        cylinder(h=track, r=radius, center=true);
}

module car(track=30, wheelbase=40) {
    body();
    translate([-wheelbase/2, -track/2, 0])
        rotate([0, 0, 0])
            simple_wheel();
    translate([-wheelbase/2, track/2, 0])
        rotate([0, 0, 0])
            simple_wheel();
    translate([wheelbase/2, -track/2, 0])
        rotate([0, 0, 0])
            simple_wheel();
    translate([wheelbase/2, track/2, 0])
        rotate([0, 0, 0])
            simple_wheel();
    translate([-wheelbase/2, 0, 0])
        axle(track=track);
    translate([wheelbase/2, 0, 0])
        axle(track=track);
}

for (i = [1 : 3]) {
    r = 70 + i * 70;
    n = 12 + i * 2;
    step = 360 / n;
    for (a = [0 : step : 359]) {
        rotate([0, 0, a])
            translate([r, 0, 0])
                car();
    }
}