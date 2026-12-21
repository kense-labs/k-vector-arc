namespace vector_arc_core;

import std;

inline fn approx_arc_len(rx: i64, ry: i64, sweep_deg: i64) -> i64 {
    let mean_r = (rx + ry) / 2;
    return (mean_r * 3142 * abs(sweep_deg)) / 180000;
}
