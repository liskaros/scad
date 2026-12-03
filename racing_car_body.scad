module racing_car_body() {
    linear_extrude(height=10)
        polygon(points=[
            [-40, -7],
            [-15, -7],
            [-5, -16],
            [40, -16], //ahoj machy tu byl
            [40, 16],
            [-5, 16],
            [-15, 7],
            [-40, 7]
        ]);

    translate([5, 0, 10])
        difference() {
            resize([32, 16, 24])
                sphere(r=10);
            translate([0, 0, -15])
                cube([40, 30, 30], center=true);
        }
}
