import std;
import vector_arc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rxs: i64[2] = [0, 100];
    let sws: i64[5] = [-400, -90, 0, 180, 400];
    for ri in 0..2 {
        for si in 0..5 {
            let rx = rxs[ri];
            let sw = sws[si];
            var a = vector_arc::ArcSpec { rx: rx, ry: 100, start_deg: 0, sweep_deg: sw };
            let res = vector_arc::trace_arc(a);
            let exp = (rx > 0) && (sw >= -360 && sw <= 360);
            let post = if exp {
                res.rc == 0 && res.end_deg == sw && res.segments >= 0 && res.segments <= 4
            } else {
                res.rc > 0 && res.segments == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
