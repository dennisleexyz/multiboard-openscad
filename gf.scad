include <BOSL2/std.scad>
include <gridfinity-rebuilt-openscad/src/core/standard.scad>
use <gridfinity-rebuilt-openscad/src/core/gridfinity-rebuilt-utility.scad>
use <gridfinity-rebuilt-openscad/src/core/gridfinity-rebuilt-holes.scad>

/* [Setup Parameters] */
$fa = 8;
$fs = 0.25; // .01

/* [Multibin] */
// number of bases along x-axis
x = 1;
// number of bases along y-axis
y = 1;
// bin height.
z = 0.5; // 0.5
assert(z > 0);
part = "Topped Multipoint Rail - Multibin Shell";
file = str(x,"x",y,"x",z," - ",part,".stl");
mu = 25;
cu = 2*mu;
scale = mu/25;
shell = search(part, "Shell");
// Insert will have holes for 10mm Diameter x 2mm high magnets.
magnets = false;
base = shell ? 6 : (magnets ? 4.2 : 0);

/* [Gridfinity] */
// Half grid sized bins.
half_grid = true;
grid_dimensions = GRID_DIMENSIONS_MM / (half_grid ? 2 : 1);
gf = [floor(x*cu/grid_dimensions.x), floor(y*cu/grid_dimensions.y)];

/* [Hidden] */
// determine what the variable "gridz" applies to based on your use case
gridz_define = 2; // [0:gridz is the height of bins in units of 7mm increments - Zack's method,1:gridz is the internal height in millimeters, 2:gridz is the overall external height of the bin in millimeters]
// overrides internal block height of bin (for solid containers). Leave zero for default height. Units: mm
height_internal = 0;
// snap gridz height to nearest 7mm increment
enable_zsnap = false;
// how should the top lip act
style_lip = 2; //[0: Regular lip, 1:remove lip subtractively, 2: remove lip and retain height]

render() difference() {
    scale(scale) import(file);
    translate([(x-1)*mu, (y-1)*mu, base*scale]) {
        gridfinityInit(gf.x, gf.y, height(z*cu-base, gridz_define, style_lip, enable_zsnap), height_internal, grid_dimensions=grid_dimensions, sl=style_lip);
        gridfinityBase([gf.x, gf.y], grid_dimensions=grid_dimensions);
    }
}