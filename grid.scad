mu = 25; // 0.1
cu = 2*mu;

src = "2x2 Multibin Panel.stl";

x = 5;
y = 4;

module src() {
    translate([-cu/4, -cu/4, -6.4])
        import(src);
}

module core() {
    render() intersection() {
        translate([-cu/2, -cu/2])
            src();
        cube(cu, true);
    }
}

module edge() {
    render() intersection() {
        translate([cu/2, -cu/2])
            src();
        cube(cu, true);
    }
}

module corner() {
    render() intersection() {
        translate([cu/2, cu/2])
            src();
        cube(cu, true);
    }
}

for (i = [0:x]) for (j = [0:y]) {
    translate([cu*i, cu*j]) {
        if (i == 0 && j == 0)
            corner();
        else if (i == x && j == 0)
            rotate(90) corner();
        else if (i == x && j == y)
            rotate(180) corner();
        else if (i == 0 && j == y)
            rotate(270) corner();
        else if (i == 0)
            edge();
        else if (j == 0)
            rotate(90) edge();
        else if (i == x)
            rotate(180) edge();
        else if (j == y)
            rotate(270) edge();
        else
            core();
    }
}