import std;
import visual_brush from "..";

fn main() {
    // Reverse drag from (50,50) to (10,10)
    let r = visual_brush::select_points(50, 50, 10, 10, 25, 30);
    assert(r.ok && r.selected && r.area == 1600);

    let zero = visual_brush::select_points(10, 10, 10, 50, 10, 20);
    assert(!zero.ok && zero.rc == 1);
    assert(visual_brush::brush_diagnostic(zero.rc) == "empty_brush_selection");

    let out = visual_brush::select_points(10, 10, 50, 50, 60, 20);
    assert(out.ok && !out.selected);
    assert(visual_brush::brush_diagnostic(0) == "ok");
    assert(visual_brush::brush_diagnostic(1) == "empty_brush_selection");
    assert(visual_brush::brush_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
