// The Reaping — first-date ticket ornament (~72×38 mm)
// Print flat on the bed; cream/gold PLA reads like vintage ticket stock.
$fn = 48;

t = 2.0;          // base thickness
rel = 0.65;       // raised text height
stub_w = 17;
body_w = 52;
h = 36;
r = 2;
hole_d = 3.4;
groove = 0.35;

module rounded_plate(w, hh, rad) {
  minkowski() {
    cube([w - 2*rad, hh - 2*rad, t], center=false);
    cylinder(r=rad, h=0.01);
  }
}

module text_line(str, size, tx, ty) {
  translate([tx, ty, t])
    linear_extrude(rel)
      text(str, size=size, font="Liberation Mono:style=Bold", halign="left", valign="baseline");
}

module ticket_2d() {
  union() {
    rounded_plate(body_w + stub_w, h, r);
  }
}

module perf_notches() {
  x = body_w;
  for (zoff = [0, h])
    translate([x, zoff, -0.01])
      cylinder(h=t+rel+0.1, d=6, $fn=48);
}

module perf_groove() {
  translate([body_w - groove/2, 1.5, t - groove])
    cube([groove, h - 3, groove + 0.01]);
}

difference() {
  ticket_2d();
  perf_notches();
  translate([body_w/2, h - 3.5, -0.01])
    cylinder(h=t + 0.5, d=hole_d, $fn=36);
  perf_groove();
}

// Raised lettering (main)
text_line("CENTURY 16 DEER PARK", 2.1, 3, 31);
text_line("THE REAPING", 5.2, 3, 23);
text_line("FRI 04/06/07", 2.4, 3, 15.5);
text_line("5:25 PM", 2.4, 28, 15.5);
text_line("BARGAIN  ADMIT 2", 2.2, 3, 9);
text_line("$16.00", 2.4, 28, 9);
text_line("FANDANGO", 1.8, 3, 4);

// Stub
text_line("ADMIT", 1.7, body_w + 2.5, 30);
text_line("TWO", 4.5, body_w + 2, 22);
text_line("04/06/07", 1.9, body_w + 2.2, 14);
text_line("5:25", 1.9, body_w + 2.5, 9);
