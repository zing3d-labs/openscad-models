# openGrid

Parametric components and kits for the [openGrid](https://makerworld.com/en/models/1179191-opengrid-wall-desk-mounting-framework-ecosystem) modular mounting system by David D.

openGrid uses a standardized 28mm grid with a snap connector spec that keeps accessories interchangeable across the ecosystem.

## Parts

| File | Description |
|------|-------------|
| `parts/opengrid_adapter.scad` | Adapter plate for hanging another system's parts on openGrid — openConnect slots, studs or snaps on the back, and Multiconnect studs or slots, Multiboard threaded or snap holes, openConnect studs or openGrid snaps on the front, each face on its own grid ([docs](parts/opengrid_adapter.md)) |
| `parts/opengrid_angle_connector.scad` | Load-bearing angle connector: slides onto openConnect connectors on the board and holds an object at a set tilt on studs, slots or snaps; a general part, first motivated by tenting a split keyboard ([design notes](parts/opengrid_angle_connector.md)) |
| `parts/opengrid_beam.scad` | Corner beam for building basket frames |
| `parts/opengrid_block.scad` | Plain block that mounts to openGrid by openConnect slots or snaps — a stop that keeps a mounted part from sliding off a horizontal board, and a spacer or riser otherwise |
| `parts/opengrid_connector.scad` | Grid connector hardware |
| `parts/opengrid_dual_sided_snap.scad` | Dual-sided snap connector for mounting objects to openGrid tiles |
| `parts/opengrid_facade.scad` | Flat panel that snaps onto openGrid tiles for a finished look ([docs](parts/opengrid_facade.md)) |
| `parts/opengrid_cupholder.scad` | Cup holder that mounts to openGrid by openConnect slots or by snaps, on a square or circular base, with optional handle slots for mugs |
| `parts/opengrid_mount_base.scad` | The base other parts mount by — a rectangular slab or a disc carrying openConnect slots, openGrid snaps, or printed openConnect studs for a slotted part to slide onto. Printable alone as a bare mounting plate |
| `parts/opengrid_inbox.scad` | Wall-mounted paper, envelope, and file inbox with optional perforated panels, mounted via openConnect slots ([docs](parts/opengrid_inbox.md)) |

## Kits

| File | Description |
|------|-------------|
| `kits/grid_basket/grid_basket.scad` | Modular snap-together storage basket — geometry and printable plate modules |
| `kits/grid_basket/mw_grid_basket.scad` | Publishing entry point for the basket: multi-plate 3MF output ([convention](../ARCHITECTURE.md)) |
| `kits/openarms/openarms.scad` | **Work in progress.** Articulated arm built from plain openGrid strips — toothed snap-in joints that lock in 15° steps with a cam lever, and a wall mount that swings side to side. The joint and wall mount work in test prints; there are no mounts for the far end of the arm yet, and parts may still change |
