import std;
import visual_brush from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for bx_i in 0..3 {
        for px_i in 0..4 {
            for py_i in 0..2 {
                let bx = if bx_i == 0 { 20 } else if bx_i == 1 { 50 } else { 0 };
                let px = px_i * 20;
                let py = if py_i == 0 { 25 } else { 80 };
                let x0 = if 20 < bx { 20 } else { bx };
                let x1 = if 20 > bx { 20 } else { bx };
                let exp = x0 != x1;
                let ins = px >= x0 && px <= x1 && py >= 10 && py <= 50;
                let r = visual_brush::select_points(20, 10, bx, 50, px, py);
                let post = if exp {
                    r.rc == 0 && r.selected == ins && r.area == (x1 - x0) * 40
                } else {
                    r.rc == 1 && !r.selected
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
