namespace sim_broadphase_core;

import std;

inline fn valid_intervals(mins: const i64[:], maxs: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if mins[i] > maxs[i] { return false; }
    }
    return true;
}
