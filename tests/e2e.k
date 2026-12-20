import std;
import sim_broadphase from "..";

fn main() {
    let mins: i64[3] = [0, 5, 10];
    let maxs: i64[3] = [5, 10, 15];
    let r = sim_broadphase::query_pairs(mins[..], maxs[..], 3);
    assert(r.ok && r.pair_count == 2);

    let bad_min: i64[2] = [10, 0];
    let bad_max: i64[2] = [5, 5];
    let e = sim_broadphase::query_pairs(bad_min[..], bad_max[..], 2);
    assert(!e.ok && e.rc == 2);
    assert(sim_broadphase::broadphase_diagnostic(e.rc) == "inverted_aabb_interval");
    assert(sim_broadphase::broadphase_diagnostic(0) == "ok");
    assert(sim_broadphase::broadphase_diagnostic(1) == "invalid_body_count");
    assert(sim_broadphase::broadphase_diagnostic(2) == "inverted_aabb_interval");
    assert(sim_broadphase::broadphase_diagnostic(99) == "unknown_error");
    let cov_r_1 = sim_broadphase::query_pairs(mins[..], maxs[..], -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
