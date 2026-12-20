import std;
import sim_broadphase from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mins:     i64[3] = [0, 5, 10];
    let maxs:     i64[3] = [5, 10, 15];
    let bad_maxs: i64[3] = [-1, 10, 15];
    for n in -1..4 {
        for ok_b in 0..2 {
            let res = if ok_b == 1 {
                sim_broadphase::query_pairs(mins[..], maxs[..], n)
            } else {
                sim_broadphase::query_pairs(mins[..], bad_maxs[..], n)
            };
            let exp = (n >= 0) && (ok_b == 1 || n == 0);
            let exp_p = if n <= 1 { 0 } else { n - 1 };
            let post = if exp {
                res.rc == 0 && res.pair_count == exp_p
            } else {
                res.rc > 0 && res.pair_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
