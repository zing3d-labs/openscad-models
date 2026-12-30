/*
  openarms.scad

  openArms: an articulated arm built from plain openGrid strips. An arm is
  nothing but a 1 x N strip of openGrid tiles, so anything that snaps into an
  openGrid board snaps into an arm too, and any tile on an arm can be a pivot.
  Two arms join at a pair of joint snaps, one clicked into a tile of each arm,
  whose toothed faces mesh. A pin and a cam lever clamp the pair.

  ---------------------------------------------------------------------------
  The joint

      lever    ->   ___====______________     handle points any way you like
                   |cam|(hand)
      arm B    ->  ==[ snap B ]==   lever-side snap, clicked in from below, teeth down
                       /\/\/\       <- teeth mesh in the 1mm gap between arms
      arm A    ->  ==[ snap A ]==   head-side snap, clicked in from above, teeth up
      pin      ->     [===]         T head, in a cone seat in snap A's back

  - A joint snap is an openGrid snap with a round hole through it and a ring of
    radial teeth sunk into its face. The teeth sit inside the tile's hole, and
    each snap's ridges reach a little past the other arm's face, so the arms
    run 1mm apart. The head-side snap also has a seat in its back for the pin's
    head: a short round recess that narrows at 45 degrees into the hole, so
    it prints without support and centres the head. The lever-side snap's
    back is flat, for the cam.
  - The pin has a T head at one end and a small hook (the hand) at the other.
    It goes in from the back of arm A, hand first, and its head, chamfered to
    match the seat, sits in it, free to turn all the way round. Arm B drops over the hand, the
    lever clips onto it, and the lever is swung to wherever is handy and
    pulled down. The cam bears on snap B's back.
  - The lever's axle is part of the lever. It clicks into the hand's mouth past
    a springy lower jaw, so the lever stays on the pin while it is open. The
    clamping load presses the axle into the solid top of the hand.
  - The pin is printed lying flat and the lever on its handle, so every load
    runs along the layers and neither needs support.
  - The cam has a small over-centre detent: its highest point is just before
    the locked position, so a locked lever stays locked.
  - With the lever up, the joint opens far enough for the teeth to clear, so
    the arms can be turned to a new angle with the lever still on.
  - The pin's length sets how hard the joint clamps; the test kit has three.
  - Heavy (13.8mm) arms are the default: Full arms work but flex more.

  ---------------------------------------------------------------------------
  The wall mount

  Holds an arm out from an openGrid wall (Lite, Full or Heavy), standing on
  edge, swinging side to side in 15 degree steps. A bracket hangs on the
  wall from two openConnect connectors and carries a shelf; a turret sits on
  the shelf, joined to it by an ordinary joint (snaps, pin and lever); and an
  arm clip, clicked into the arm's end hole, slides down between rails on the
  turret's side. The arm's own joints, with the arm on edge, then tilt it up
  and down. Use Lite openConnect connectors on a Lite wall, standard ones on
  Full or Heavy.

  ---------------------------------------------------------------------------
  Licensing

  The joint snap's teeth, hole and seat, the pin and the lever are original
  work by zing3d-labs, licensed under the repository license, CC BY-NC-SA 4.0
  (see ../../../LICENSE).

  The arms are openGrid tiles from QuackWorks' openGrid/openGrid.scad
  (openGrid designed by DavidD, OpenSCAD by BlackjackDuck; openGrid Heavy
  after KYZ Design), and the joint snap's plug is QuackWorks'
  openGrid/opengrid-snap.scad (design by David D, OpenSCAD by metasyntactic).
  Both are licensed CC BY-NC-SA 4.0, the same terms as this repository.

  The wall bracket's openConnect slots come from mitufy's connector library
  (external/opengrid-projects/lib/openconnect_lib.scad), licensed CC BY 4.0;
  openConnect: https://www.printables.com/model/1559478-openconnect-opengrids-own-connector-system
  ---------------------------------------------------------------------------
*/

include <../../../external/BOSL2/std.scad>
use <../../../external/QuackWorks/openGrid/openGrid.scad>
use <../../../external/QuackWorks/openGrid/opengrid-snap.scad>
include <../../../external/opengrid-projects/lib/openconnect_lib.scad>

/* [Part] */
// What to show. "Test Kit" lays out one joint's worth of parts for a test print; "Wall Mount Kit" the wall mount's own parts.
Part = "Assembly"; // [Assembly, Arm, Head-Side Snap, Lever-Side Snap, Pin, Lever, Test Kit, Wall Mount, Wall Bracket, Turret, Arm Clip, Wall Mount Kit]

/* [Arm] */
// Length in openGrid tiles.
Arm_Length_Units = 4; // [1:1:10]
// Heavy is the 13.8mm double tile, and the stiffer arm; Full is a standard 6.8mm openGrid tile.
Arm_Grid = "Heavy"; // [Full, Heavy]

/* [Joint] */
// The two arms this joint clamps together. Sets the joint snaps' plugs and the pin's length.
Joint = "Heavy + Heavy"; // [Heavy + Heavy, Full + Heavy, Full + Full]
// Teeth around the pivot. 24 gives 15-degree steps.
Teeth = 24; // [12:2:36]
// How far the cam squeezes past first contact, in mm. More clamps harder; the pin's length carries it.
Clamp_Preload = 1.4; // [0:0.1:3]
// Lever length from the pivot, in mm.
Lever_Length = 32; // [26:1:70]

/* [Wall Mount] */
// The arm's swing in the preview, in degrees from straight out.
Wall_Swing = 30; // [-90:15:90]

/* [Hidden] */
$fn = 64;

if (Part == "Assembly")
  openArmsJointAssembly(joint=Joint, lengthUnits=Arm_Length_Units, teeth=Teeth, preload=Clamp_Preload, leverLength=Lever_Length);
else if (Part == "Arm")
  openArm(lengthUnits=Arm_Length_Units, grid=Arm_Grid);
else if (Part == "Head-Side Snap")
  openArmsJointSnap(grid=Arm_Grid, teeth=Teeth, side="head", printable=true);
else if (Part == "Lever-Side Snap")
  openArmsJointSnap(grid=Arm_Grid, teeth=Teeth, side="lever", printable=true);
else if (Part == "Pin")
  openArmsPin(grip=openArmsJointGrip(Joint), preload=Clamp_Preload, printable=true);
else if (Part == "Lever")
  openArmsLever(leverLength=Lever_Length, printable=true);
else if (Part == "Test Kit")
  openArmsTestKit(joint=Joint, teeth=Teeth, preload=Clamp_Preload, leverLength=Lever_Length);
else if (Part == "Wall Mount")
  openArmsWallMountAssembly(lengthUnits=Arm_Length_Units, armGrid=Arm_Grid, teeth=Teeth, preload=Clamp_Preload, leverLength=Lever_Length, swing=Wall_Swing);
else if (Part == "Wall Bracket")
  openArmsWallBracket(printable=true);
else if (Part == "Turret")
  openArmsTurret();
else if (Part == "Arm Clip")
  openArmsArmClip(printable=true);
else if (Part == "Wall Mount Kit")
  openArmsWallMountKit(teeth=Teeth);

// ---------------------------------------------------------------------------
// Dimensions shared by the parts. Functions rather than variables, so a kit
// that pulls this file in with `use` sees them. Heights are in 0.2mm steps.

function openArmsTile() = 28;
function openArmsGridThickness(grid) = grid == "Heavy" ? 13.8 : 6.8;
function openArmsJointGrids(joint) = [joint == "Heavy + Heavy" ? "Heavy" : "Full", joint == "Full + Full" ? "Full" : "Heavy"];

// Joint snap. The plug is an openGrid snap (6.8mm deep); a Heavy plug carries
// on below it to the tile's far face.
function openArmsSnapDepth() = 6.8;
function openArmsPlugDepth(grid) = openArmsGridThickness(grid);
// Gap between the two arms' faces.
function openArmsArmGap() = 1.0;
// Teeth: each snap's valleys sit this far below its own arm's face, so the
// other snap's ridges reach that far into this arm's hole.
function openArmsToothSink() = 0.4;
function openArmsToothHeight() = openArmsArmGap() + 2 * openArmsToothSink();
function openArmsRingInner() = openArmsHoleDiameter() / 2 + 0.5;
function openArmsRingOuter() = 11.4; // inside the tile's hole
// The thickness the pin clamps: snap A's back to snap B's back.
function openArmsJointGrip(joint) =
  let (g = openArmsJointGrids(joint)) openArmsPlugDepth(g[0]) + openArmsArmGap() + openArmsPlugDepth(g[1]);

// Round hole through each snap: the hand passes through it.
function openArmsHoleDiameter() = 14.4;
// Seat in the head-side snap's back: a round recess, then a 45 degree cone
// narrowing into the hole. The head's ends are chamfered to the same cone,
// so it centres itself, turns, and the seat prints without support.
function openArmsHeadPocketDiameter() = 21.6;
function openArmsHeadRecess() = 1.2; // the straight part, from the snap's back
function openArmsSeatDepth() = openArmsHeadRecess() + (openArmsHeadPocketDiameter() - openArmsHoleDiameter()) / 2;
// The head's top stops this far short of the hole, so it bears on the cone.
function openArmsSeatStandoff() = 0.4;
// The head's top face, measured from the snap's back.
function openArmsHeadBearing() = openArmsSeatDepth() - openArmsSeatStandoff();

// Pin. Printed lying flat, so it is the same thickness all the way along.
function openArmsPinThickness() = 8;
function openArmsShaftDiameter() = 10;
function openArmsHead() = [20, 8, 4]; // across, thick, tall
function openArmsHandWidth() = 12; // with its corners chamfered, fits through the hole
function openArmsHandChamfer() = 1;
// The axle sits off the pin's axis, towards the mouth, so the side of the
// hand that carries the clamping load is as wide as it can be.
function openArmsAxleOffset() = -1.5;
function openArmsHandAbove() = 8.7; // hand top, above the axle's centre
function openArmsHandBelow() = 7.8; // hand bottom, below the axle's centre
// Lever axle and the cheeks either side of the hand.
function openArmsAxleDiameter() = 5;
function openArmsAxleClearance() = 0.4;
function openArmsShoulderDiameter() = 10;
function openArmsCheekInner() = 8.4; // well clear of the hole
function openArmsCheekThickness() = 4;
// Cam: pivot to snap B's back.
function openArmsCamLock() = 13; // locked
function openArmsCamPeak() = 13.2; // the over-centre high point
function openArmsCamPeakAngle() = 8; // degrees of lift at the high point
function openArmsCamOpen() = 7.6; // lever up: reached at 80 degrees, held to past 95
// With the lever up, the pin hangs by its hand and the joint opens by the
// cam's lock height less the hand's reach below the axle, less the preload:
// enough for the teeth to clear each other, so the arms turn without taking
// the lever off.

// ---------------------------------------------------------------------------
// Arm

// One arm: a plain 1 x N openGrid strip lying along +X, its first tile centred
// on the origin, bottom face on z = 0.
module openArm(lengthUnits = 4, grid = "Heavy") {
  tile = openArmsTile();
  right((lengthUnits - 1) * tile / 2) {
    if (grid == "Heavy")
      openGridHeavy(Board_Width=lengthUnits, Board_Height=1, tileSize=tile, anchor=BOT, Connector_Holes=true);
    else
      openGrid(
        Board_Width=lengthUnits, Board_Height=1, tileSize=tile,
        Tile_Thickness=openArmsGridThickness(grid), anchor=BOT, Connector_Holes=true
      );
  }
}

// ---------------------------------------------------------------------------
// Joint snap

// A joint snap in its working position: the arm's face at z = 0, the plug
// below it (into the tile), the teeth around z = 0. `side` is "head" (a pocket
// in the back for the pin's head) or "lever" (a flat back for the cam).
// Printed the same way up, plug on the bed.
module openArmsJointSnap(grid = "Heavy", teeth = 24, side = "head", printable = false) {
  plug = openArmsPlugDepth(grid);
  snap = openArmsSnapDepth();
  sink = openArmsToothSink();
  h = openArmsToothHeight();
  ro = openArmsRingOuter();
  hole = openArmsHoleDiameter();
  module body() {
    difference() {
      union() {
        difference() {
          union() {
            openGridSnap(lite=false, directional=false, anchor=TOP);
            // a Heavy plug carries on to the far face, a little inside the snap's outline
            if (plug > snap) down(snap - 0.01) cuboid([24.2, 24.2, plug - snap + 0.01], rounding=4.5, edges="Z", $fn=2, anchor=TOP);
          }
          // pocket for the tooth ring, with room round it for the other snap's ridges
          down(2 * sink) cyl(r=ro + 0.3, h=10, anchor=BOT);
        }
        // the lever-side ring is turned half a tooth, so once it is flipped to
        // face the head side its ridges land in the valleys with the two
        // tiles square to each other: arms line up at whole steps
        zrot(side == "lever" ? 180 / teeth : 0)
          openArmsToothRing(teeth=teeth, z_valley=-sink, z_ridge=h - sink, z_floor=-2 * sink - 0.01);
      }
      if (side == "head") {
        rp = openArmsHeadPocketDiameter() / 2;
        down(plug + 0.01) cyl(r=rp, h=openArmsHeadRecess() + 0.02, anchor=BOT);
        down(plug - openArmsHeadRecess()) cyl(r1=rp, r2=hole / 2, h=rp - hole / 2, anchor=BOT);
        cyl(d=hole, h=4 * plug + 10);
      } else {
        cyl(d=hole, h=4 * plug + 10);
        // ease the hand in at the back
        down(plug + 0.01) cyl(d1=hole + 1.2, d2=hole, h=0.6, anchor=BOT);
      }
    }
  }
  if (printable)
    up(plug) body();
  else
    body();
}

// A ring of radial V teeth: ridges at z_ridge, valleys at z_valley, sitting on
// a flat floor at z_floor. Valleys are at multiples of the tooth pitch and
// ridges half a pitch between them, so a copy flipped over and turned by half
// a pitch meshes with it.
module openArmsToothRing(teeth = 24, z_valley, z_ridge, z_floor, ri = undef, ro = undef) {
  ri = is_undef(ri) ? openArmsRingInner() : ri;
  ro = is_undef(ro) ? openArmsRingOuter() : ro;
  n = 2 * teeth;
  ang = [for (k = [0:n - 1]) k * 360 / n];
  zt = [for (k = [0:n - 1]) k % 2 == 0 ? z_valley : z_ridge];
  pts = concat(
    [for (k = [0:n - 1]) [ri * cos(ang[k]), ri * sin(ang[k]), zt[k]]], // inner top    0..n-1
    [for (k = [0:n - 1]) [ro * cos(ang[k]), ro * sin(ang[k]), zt[k]]], // outer top    n..2n-1
    [for (k = [0:n - 1]) [ri * cos(ang[k]), ri * sin(ang[k]), z_floor]], // inner bottom 2n..3n-1
    [for (k = [0:n - 1]) [ro * cos(ang[k]), ro * sin(ang[k]), z_floor]] // outer bottom 3n..4n-1
  );
  I = function(k) k % n;
  O = function(k) n + k % n;
  IB = function(k) 2 * n + k % n;
  OB = function(k) 3 * n + k % n;
  faces = [
    for (k = [0:n - 1]) each [
      [I(k), I(k + 1), O(k + 1)],
      [I(k), O(k + 1), O(k)], // top
      [IB(k), OB(k), OB(k + 1), IB(k + 1)], // bottom
      [O(k), O(k + 1), OB(k + 1), OB(k)], // outer wall
      [I(k + 1), I(k), IB(k), IB(k + 1)], // inner wall
    ],
  ];
  polyhedron(points=pts, faces=faces, convexity=4);
}

// ---------------------------------------------------------------------------
// Pin

// The pin's length from the head's bearing face to the axle's centre.
function openArmsPinLength(grip, preload) = grip - openArmsHeadBearing() + openArmsCamLock() - preload;

// The hand, in the pin's XZ plane with the axle's centre at the origin: the
// mouth opens towards -X, and its lower jaw is a finger cut free by a slit so
// it springs open to let the axle in.
module openArmsHandProfile() {
  w = openArmsHandWidth();
  above = openArmsHandAbove();
  below = openArmsHandBelow();
  off = openArmsAxleOffset();
  hole_r = (openArmsAxleDiameter() + openArmsAxleClearance()) / 2;
  mouth = openArmsAxleDiameter() - 0.15; // the axle clicks past it
  jaw = 2;
  slit = 0.8;
  difference() {
    translate([-w / 2 - off, -below]) offset(r=2) offset(delta=-2) square([w, below + above]);
    circle(r=hole_r);
    // mouth, with a lead-in
    translate([-w / 2 - off - 1, -mouth / 2]) square([w / 2 + off + 1, mouth]);
    translate([-off, 0]) polygon([[-w / 2 - 0.01, -mouth / 2 - 1], [-w / 2 + 1.5, -mouth / 2], [-w / 2 + 1.5, mouth / 2], [-w / 2 - 0.01, mouth / 2 + 1]]);
    // slit under the lower jaw, long enough that the jaw flexes easily
    translate([-w / 2 - off - 1, -mouth / 2 - jaw - slit]) square([w / 2 + off + 4, slit]);
  }
}

// Pin, standing on its axis: the head's bearing face at z = 0, the head below
// it, the hand on top with the axle's centre at openArmsPinLength, offset by
// openArmsAxleOffset along X. The head
// lies along X; the lever's axle along Y. The head's ends are cut to the seat's cone; it turns freely in it. `marks` puts that many dimples on
// the head, to tell test pins apart.
module openArmsPin(grip, preload = 1.4, marks = 0, printable = false) {
  th = openArmsPinThickness();
  head = openArmsHead();
  len = openArmsPinLength(grip, preload);
  module body() {
    difference() {
      union() {
        // the head, its ends cut to the seat's 45 degree cone
        intersection() {
          down(head[2]) cuboid(head, chamfer=1, edges=["Z", BOT], anchor=BOT);
          rt = openArmsHoleDiameter() / 2 + openArmsSeatStandoff();
          cyl(r1=rt + head[2] + 0.01, r2=rt, h=head[2] + 0.01, anchor=TOP);
        }
        // round, flattened to the pin's thickness; the round meets the flats
        // at 45 degrees, so it prints lying down
        intersection() {
          down(1) cyl(d=openArmsShaftDiameter(), h=len - openArmsHandBelow() + 2, anchor=BOT);
          cuboid([20, th, 4 * len], anchor=CENTER);
          zrot(45) cuboid([7 * sqrt(2), 7 * sqrt(2), 4 * len], anchor=CENTER);
        }
        // the hand, its long edges chamfered so it fits through the snaps' holes
        up(len) intersection() {
          right(openArmsAxleOffset()) xrot(90) linear_extrude(th, center=true) openArmsHandProfile();
          cuboid([openArmsHandWidth(), th, 40], chamfer=openArmsHandChamfer(), edges="Z");
        }
      }
      for (i = [0:1:marks - 1])
        right((i - (marks - 1) / 2) * 4) down(head[2] / 2) back(th / 2) sphere(d=2, $fn=16);
    }
  }
  if (printable)
    up(th / 2) xrot(90) body();
  else
    body();
}

// ---------------------------------------------------------------------------
// Lever

// Cam radius (pivot to snap B's back) as a function of lever angle: 0 = locked,
// lying flat; 90 = standing straight up.
function openArmsCamRadius(a) =
  let (lock = openArmsCamLock(), peak = openArmsCamPeak(), pa = openArmsCamPeakAngle(), open = openArmsCamOpen()) a <= pa ? lock + (peak - lock) * a / pa
  : peak + (open - peak) * min(1, (a - pa) / (80 - pa));

// The cam profile in the lever's own XZ plane: pivot at the origin, handle
// along +X, snap below. A contact angle a points along (-sin a, -cos a).
module openArmsCamProfile() {
  union() {
    polygon(concat([[0, 0]], [for (a = [-25:2:100]) let (r = openArmsCamRadius(a)) [-sin(a) * r, -cos(a) * r]]));
    circle(r=openArmsShoulderDiameter() / 2 + 1.2);
  }
}

// The handle's flat top, above the pivot. The lever prints upside down on it,
// and it is high enough that the cam lobe stays inside a 45-degree slope from
// it, so nothing needs support.
function openArmsLeverTop() = 9;

// Lever, in its own frame: pivot axis along Y through the origin, handle along
// +X, cam below. The axle is part of the lever.
module openArmsLever(leverLength = 32, printable = false) {
  cheek = openArmsCheekThickness();
  inner = openArmsCheekInner();
  span = 2 * (inner + cheek);
  band_lo = -3;
  band_hi = openArmsLeverTop();
  // where the bridge between the cheeks may begin: clear of the hand as the
  // lever swings through 90 degrees
  hand_reach = norm([openArmsHandWidth() / 2 + abs(openArmsAxleOffset()), max(openArmsHandAbove(), openArmsHandBelow())]);
  bridge_x = hand_reach + 1.5;
  axle_r = openArmsAxleDiameter() / 2;
  ro = openArmsCamOpen();
  fill_x = (-band_hi - sqrt(2 * ro * ro - band_hi * band_hi)) / 2;

  module body() {
    union() {
      for (s = [-1, 1])
        back(s * (inner + cheek / 2)) xrot(90)
            linear_extrude(cheek, center=true) intersection() {
                union() {
                  openArmsCamProfile();
                  translate([0, band_lo]) square([bridge_x + 1, band_hi - band_lo]);
                  // fill under the 45-degree slope from the handle's top, out
                  // to where the slope meets the cam's open radius
                  polygon([[0, band_hi], [fill_x, band_hi + fill_x], [-ro * sin(96), -ro * cos(96)], [0, 0]]);
                }
                // nothing overhangs past 45 degrees when printed on the top
                polygon([[-30, band_hi - 30], [0, band_hi], [leverLength + 1, band_hi], [leverLength + 1, -30], [-30, -30]]);
              }
      // shoulders keep the lever centred on the hand; they run up to the
      // handle's top so the lever prints without hanging cylinders
      sh = inner - openArmsPinThickness() / 2 - 0.3 + 0.01;
      for (s = [-1, 1])
        back(s * (openArmsPinThickness() / 2 + 0.3 + sh / 2)) hull() {
            ycyl(d=openArmsShoulderDiameter(), h=sh);
            up(band_hi) cuboid([openArmsShoulderDiameter(), sh, 0.01], anchor=TOP);
          }
      // the axle: flat on its top so it prints as a bridge between the shoulders
      intersection() {
        ycyl(r=axle_r, h=span - 1);
        down(axle_r) cuboid([2 * axle_r, span, 2 * axle_r - 0.4], anchor=BOT);
      }
      // bridge and handle
      hull() {
        translate([bridge_x, -span / 2, band_lo]) cube([1, span, band_hi - band_lo]);
        translate([leverLength - 4, -span / 2 + 2, band_lo]) cube([4, span - 4, band_hi - band_lo]);
      }
    }
  }
  // printed on the flat top of the handle, cam lobe up
  if (printable)
    up(band_hi) xrot(180) body();
  else
    body();
}

// ---------------------------------------------------------------------------
// Wall mount
//
// Holds an arm out from an openGrid wall, standing on edge, and lets it swing
// side to side about a vertical axis, locked in 15 degree steps by an
// ordinary joint. Three printed parts plus a joint's snaps, pin and lever,
// and two openConnect connectors:
//
//   bracket     hangs on the connectors by openConnect slots in its back; a
//               Heavy tile cell sticks out as a shelf, with a head-side joint
//               snap clicked into it, teeth up
//   turret      a Heavy tile cell sitting on the shelf, with a lever-side
//               joint snap clicked into it, teeth down; a wall on one side
//               carries dovetail rails
//   arm clip    an openGrid snap on a dovetailed plate: it clicks into the
//               arm's end hole and slides down between the turret's rails
//
// The joint snaps click in separately because each part then prints flat with
// no supports: the toothed faces always print facing up.
//
// The lever locks pointing anywhere across the half of the circle away from
// the arm; towards the arm it meets the turret's wall. Raised, it clears
// everything.
//
// Frame: the wall's face is y = 0, the room is +y, and the shelf's top is
// z = 0. The bracket's top is level with the shelf's top, so an arm
// swinging above the shelf passes over it.

function openArmsWallBracketUnits() = 2; // tall, in tiles: one connector per tile
// The bracket's upright: openConnect slots in its back, as wide as a tile.
function openArmsUprightThickness() = 8;
// The pivot's distance out from the wall. Swung towards the wall, the arm's
// back corner (34.8 out to the side of the pivot and 14 behind it, so 37.5
// from it) clears the wall grid by 1.5. The arm passes over the upright,
// whose top is level with the shelf's.
function openArmsWallReach() = 39;
// Clearance each side between the arm clip's tapered edges and the turret's
// rails.
function openArmsDovetailClearance() = 0.25;
// Turret: a side wall carrying the rails, the rails' depth, and how far the
// rails reach past the tile's sides.
function openArmsTurretWall() = 3;
function openArmsClipPlate() = 4; // the clip's plate, and the rails' depth
function openArmsClipTaper() = 1.5; // each edge of the clip narrows by this from back to front
function openArmsClipLedge() = 2; // stop at the foot of the rails
function openArmsArmHeight() = openArmsTile();

// Bracket, in the wall frame: the upright's back on the wall, with an
// openConnect slot per tile (slide down to lock), and the shelf, a Heavy tile
// cell, with the pivot at y = openArmsWallReach(). Printed upside down: the
// shelf flat on the bed, the slots running up the upright's back.
module openArmsWallBracket(printable = false) {
  tile = openArmsTile();
  u = openArmsUprightThickness();
  n = openArmsWallBracketUnits();
  h = n * tile;
  sh = openArmsGridThickness("Heavy");
  reach = openArmsWallReach();
  module body() {
    difference() {
      union() {
        translate([-tile / 2, 0, -h]) cube([tile, u, h]);
        // neck out to the shelf
        translate([-tile / 2, u - 0.01, -sh]) cube([tile, reach - tile / 2 - u + 0.5, sh]);
      }
      // The same turn as the inbox's mount, then half a turn about the
      // vertical so the slot mouths face the wall at y = 0. Rotations only:
      // the connector head is chiral.
      down(h / 2) zrot(180) xrot(90) rot(180, v=BACK)
        openconnect_slot_grid(
          slot_type="slot", horizontal_grids=1, vertical_grids=n,
          slot_slide_direction="Up", slot_position="All",
          slot_lock_distribution="All", slot_lock_side="Left",
          excess_thickness=EPS, anchor=TOP);
    }
    translate([0, reach, -sh]) openArm(lengthUnits=1, grid="Heavy");
  }
  if (printable)
    xrot(180) body();
  else
    body();
}

// Turret, with the pivot at the origin and the tile's bottom face (towards
// the shelf) at z = 0. The rails face +x. Printed as it stands.
module openArmsTurret() {
  tile = openArmsTile();
  sh = openArmsGridThickness("Heavy");
  w = openArmsTurretWall();
  p = openArmsClipPlate();
  tp = openArmsClipTaper();
  c = openArmsDovetailClearance();
  ah = openArmsArmHeight();
  x0 = tile / 2 + w; // the wall's outer face
  rw = tile / 2 + w; // rails' outer edges, either side
  openArm(lengthUnits=1, grid="Heavy");
  difference() {
    union() {
      translate([tile / 2 - 0.5, -rw, 0]) cube([w + 0.5, 2 * rw, ah]);
      // rails, undercut to hold the clip's tapered edges
      for (m = [0, 1]) mirror([0, m, 0])
        translate([0, 0, 0]) linear_extrude(ah)
          polygon([[x0 - 0.01, tile / 2 + c], [x0 - 0.01, rw], [x0 + p, rw], [x0 + p, tile / 2 - tp + c]]);
      // stop at the rails' foot
      translate([x0 - 0.01, -rw, 0]) cube([p + 0.01, 2 * rw, openArmsClipLedge()]);
    }
  }
}

// Arm clip, in the turret's frame: the plate between the rails, resting on
// the stop, and the snap facing +x into the arm's end hole at the arm's
// mid-height. Printed on its back, snap up.
module openArmsArmClip(printable = false) {
  tile = openArmsTile();
  x0 = tile / 2 + openArmsTurretWall();
  p = openArmsClipPlate();
  tp = openArmsClipTaper();
  ah = openArmsArmHeight();
  lg = openArmsClipLedge();
  module body() {
    // 0.2mm off the turret's wall, edges tapered to the rails' undercut
    b = 0.2;
    hb = tile / 2 - tp * b / p;
    translate([0, 0, lg]) linear_extrude(ah - lg)
      polygon([[x0 + b, -hb], [x0 + b, hb], [x0 + p, tile / 2 - tp], [x0 + p, -tile / 2 + tp]]);
    translate([x0 + p - 0.01, 0, ah / 2]) yrot(-90) openGridSnap(lite=false, directional=false, anchor=TOP);
  }
  if (printable)
    // back on the bed, snap up
    yrot(-90) left(x0 + 0.2) down(ah / 2) body();
  else
    body();
}

// The wall mount put together, with the arm swung `swing` degrees from
// straight out (rounded to a whole step).
module openArmsWallMountAssembly(lengthUnits = 4, armGrid = "Heavy", teeth = 24, preload = 1.4, leverLength = 32, swing = 30, leverTurn = 200, leverAngle = 0) {
  tile = openArmsTile();
  sh = openArmsGridThickness("Heavy");
  grip = openArmsJointGrip("Heavy + Heavy");
  pitch = 360 / teeth;
  a = round(swing / pitch) * pitch;
  bearing = openArmsHeadBearing();
  axle_z = bearing + openArmsPinLength(grip, preload);
  gap = openArmsArmGap();
  x_arm = tile / 2 + openArmsTurretWall() + openArmsClipPlate();
  color("#9aa3ad") xrot(90) fwd(tile) openGrid(Board_Width=3, Board_Height=4, tileSize=tile, anchor=BOT);
  color("orange") openArmsWallBracket();
  back(openArmsWallReach()) {
    color("tomato") openArmsJointSnap(grid="Heavy", teeth=teeth, side="head");
    // straight out is +y; the turret's rails face +x, so the arm runs along +y
    zrot(a) up(gap) {
      color("darkorange") openArmsTurret();
      color("mediumpurple") zflip() openArmsJointSnap(grid="Heavy", teeth=teeth, side="lever");
      color("royalblue") openArmsArmClip();
      color("silver") right(x_arm) up(openArmsArmHeight() / 2)
        multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) openArm(lengthUnits=lengthUnits, grid=armGrid);
    }
    zrot(leverTurn) {
      color("dimgray") down(sh) up(bearing) openArmsPin(grip=grip, preload=preload);
      color("gold") down(sh) up(axle_z) right(openArmsAxleOffset()) yrot(-leverAngle) openArmsLever(leverLength=leverLength);
    }
  }
}

// The wall mount's own parts laid out for printing: bracket, turret, clip,
// and a head-side and a lever-side snap. The pin and lever are the arm
// joint's; the openConnect connectors come from openConnect's own generator.
module openArmsWallMountKit(teeth = 24) {
  right(10) back(-6) openArmsWallBracket(printable=true);
  right(-40) back(20) openArmsTurret();
  right(-40) fwd(30) openArmsArmClip(printable=true);
  for (i = [0:1]) right(80 + i * 32) fwd(40) openArmsJointSnap(grid="Heavy", teeth=teeth, side=i == 0 ? "head" : "lever", printable=true);
}

// ---------------------------------------------------------------------------
// Assemblies

// One joint, locked. Arm A lies along +X with snap A clicked into its first
// tile from above; arm B is turned over, with snap B clicked into it from
// below, and swung to armAngle. leverAngle 0 is locked, 90 is fully open.
module openArmsJointAssembly(joint = "Heavy + Heavy", lengthUnits = 4, teeth = 24, preload = 1.4, leverLength = 32, armAngle = 135, leverAngle = 0, leverTurn = 60) {
  g = openArmsJointGrids(joint);
  ta = openArmsGridThickness(g[0]);
  grip = openArmsJointGrip(joint);
  pitch = 360 / teeth;
  b_angle = round(armAngle / pitch) * pitch;
  face_b = ta + openArmsArmGap(); // arm B's face, towards arm A
  bearing = openArmsHeadBearing(); // the head's top, in snap A's seat
  axle_z = bearing + openArmsPinLength(grip, preload);

  color("orange") openArm(lengthUnits=lengthUnits, grid=g[0]);
  color("tomato") up(ta) openArmsJointSnap(grid=g[0], teeth=teeth, side="head");
  color("steelblue") up(face_b) zrot(b_angle) openArm(lengthUnits=lengthUnits, grid=g[1]);
  color("mediumpurple") up(face_b) zrot(b_angle) zflip() openArmsJointSnap(grid=g[1], teeth=teeth, side="lever");
  // the pin and lever may point any way; leverTurn sets which
  zrot(leverTurn) {
    color("dimgray") up(bearing) openArmsPin(grip=grip, preload=preload);
    color("gold") up(axle_z) right(openArmsAxleOffset()) yrot(-leverAngle) openArmsLever(leverLength=leverLength);
  }
}

// One joint's worth of parts laid out for printing: two short arms, a
// head-side and a lever-side snap, the lever, and three pins 0.4mm apart in length, marked with one, two
// and three dimples from loosest to tightest.
module openArmsTestKit(joint = "Heavy + Heavy", teeth = 24, preload = 1.4, leverLength = 32) {
  g = openArmsJointGrids(joint);
  openArm(lengthUnits=3, grid=g[0]);
  back(32) openArm(lengthUnits=3, grid=g[1]);
  for (i = [0:1]) right(98) back(i * 32) openArmsJointSnap(grid=g[i], teeth=teeth, side=i == 0 ? "head" : "lever", printable=true);
  for (i = [0:2])
    fwd(30 + i * 24) right(-14) zrot(-90) openArmsPin(grip=openArmsJointGrip(joint), preload=preload - 0.4 + i * 0.4, marks=i + 1, printable=true);
  fwd(40) right(60) openArmsLever(leverLength=leverLength, printable=true);
}
