include <BOSL2/std.scad>

mu = 25;

h = 0.5; // 0.5

module bot() {
    render() intersection() {
        import("1H - Bin-To-Bin Rail Click Connector.stl");
        cuboid([8.8, 22.75, mu/2], anchor=BOT);
    }
}

module mid() {
    render() intersection() {
        down(mu/2)
            import("1H - Bin-To-Bin Rail Click Connector.stl");
        cuboid([4, 15.2, mu], anchor=BOT);
    }
}

module top() {
    render() intersection() {
        down(mu*3/2)
            import("1H - Bin-To-Bin Rail Click Connector.stl");
        cuboid([4, 15.2, mu/2], anchor=BOT);
    }
}

bot();
zcopies(mu, n=(h-1/2)*2, sp=[0,0,mu/2]) mid();
up(mu/2+(h-1/2)*2*mu) top();