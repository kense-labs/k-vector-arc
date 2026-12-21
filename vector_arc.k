namespace vector_arc;

import std;
import .internal.vector_arc_core;

struct ArcSpec {
    rx:        i64 = 100,
    ry:        i64 = 100,
    start_deg: i64 = 0,
    sweep_deg: i64 = 90,
}

struct ArcTrace {
    ok:         bool = false,
    rc:         i64  = 0,
    end_deg:    i64  = 0,
    arc_length: i64  = 0,
    segments:   i64  = 0,
}

inline fn arc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ellipse_radii"; }
    if rc == 2 { return "sweep_angle_out_of_range"; }
    return "unknown_error";
}

inline fn trace_arc(req: ArcSpec&) -> ArcTrace {
    if req.rx <= 0 || req.ry <= 0 || req.rx > 10000 || req.ry > 10000 {
        return ArcTrace { ok: false, rc: 1, .. };
    }
    if req.sweep_deg < -360 || req.sweep_deg > 360 {
        return ArcTrace { ok: false, rc: 2, .. };
    }
    let segs = if req.sweep_deg == 0 { 0 } else { (abs(req.sweep_deg) + 89) / 90 };
    return ArcTrace {
        ok:         true,
        rc:         0,
        end_deg:    req.start_deg + req.sweep_deg,
        arc_length: vector_arc_core::approx_arc_len(req.rx, req.ry, req.sweep_deg),
        segments:   segs,
    };
}
