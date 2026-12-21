namespace sim_broadphase;

import std;
import .internal.sim_broadphase_core;

struct BroadphaseResult {
    ok:         bool = false,
    rc:         i64  = 0,
    pair_count: i64  = 0,
}

inline fn broadphase_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_body_count"; }
    if rc == 2 { return "inverted_aabb_interval"; }
    return "unknown_error";
}

inline fn query_pairs(mins: const i64[:], maxs: const i64[:], n: i64) -> BroadphaseResult {
    if n < 0 || n > 16 || mins.len < n || maxs.len < n {
        return BroadphaseResult { ok: false, rc: 1, .. };
    }
    if !sim_broadphase_core::valid_intervals(mins, maxs, n) {
        return BroadphaseResult { ok: false, rc: 2, .. };
    }
    var pairs: i64 = 0;
    for i in 0..n {
        for j in (i + 1)..n {
            if mins[i] <= maxs[j] && mins[j] <= maxs[i] {
                pairs += 1;
            }
        }
    }
    return BroadphaseResult { ok: true, rc: 0, pair_count: pairs };
}
