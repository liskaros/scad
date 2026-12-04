module spoiler(width=38, height=12) {
    translate([0, -10, height/2+0.75])
        cube([5, 2, height+1.5], center=true);
    translate([0, 10, height/2+0.75])
        cube([5, 2, height+1.5], center=true);

    translate([-4, 0, height])
        rotate([90, 0, 0])
            linear_extrude(height=width, center=true)
                polygon(points=[
                    [0, 0],
                    [10, 2],
                    [10, 4],
                    [0, 1.5]
                ]);
}
