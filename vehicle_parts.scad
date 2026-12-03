module simple_wheel(wheel_radius=10, wheel_width=8) {
    rotate([90, 0, 0])
        cylinder(h=wheel_width, r=wheel_radius, center=true);
}

module axle(track=40, radius=2) {
    rotate([90, 0, 0])
        cylinder(h=track, r=radius, center=true);
}