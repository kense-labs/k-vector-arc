import std;
import vector_arc from "..";

fn main() {
    var a = vector_arc::ArcSpec { rx: 100, ry: 100, start_deg: 0, sweep_deg: 180 };
    let r = vector_arc::trace_arc(a);
    assert(r.ok && r.end_deg == 180 && r.segments == 2 && r.arc_length == 314);

    var bad = vector_arc::ArcSpec { rx: 0, ry: 100, start_deg: 0, sweep_deg: 90 };
    let e = vector_arc::trace_arc(bad);
    assert(!e.ok && e.rc == 1);
    assert(vector_arc::arc_diagnostic(e.rc) == "invalid_ellipse_radii");

    var z = vector_arc::ArcSpec { rx: 50, ry: 50, start_deg: 30, sweep_deg: 0 };
    let r2 = vector_arc::trace_arc(z);
    assert(r2.ok && r2.segments == 0 && r2.arc_length == 0);
    print("E2E OK");
}
