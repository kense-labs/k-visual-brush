namespace visual_brush;

import std;
import .internal.visual_brush_core;

struct BrushResult {
    ok:       bool = false,
    rc:       i64  = 0,
    selected: bool = false,
    area:     i64  = 0,
}

inline fn brush_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_brush_selection"; }
    return "unknown_error";
}

inline fn select_points(ax: i64, ay: i64, bx: i64, by: i64, px: i64, py: i64) -> BrushResult {
    let x0 = visual_brush_core::min_i64(ax, bx);
    let x1 = visual_brush_core::max_i64(ax, bx);
    let y0 = visual_brush_core::min_i64(ay, by);
    let y1 = visual_brush_core::max_i64(ay, by);
    if x0 == x1 || y0 == y1 {
        return BrushResult { ok: false, rc: 1, .. };
    }
    let inside = px >= x0 && px <= x1 && py >= y0 && py <= y1;
    return BrushResult { ok: true, rc: 0, selected: inside, area: (x1 - x0) * (y1 - y0) };
}
