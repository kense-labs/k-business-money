import std;
import business_money from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nums: const i64[4] = [1, 3, 5, 7];
    let dens: const i64[2] = [0, 2];
    let scs:  const i64[2] = [2, 5];
    for ni in 0..4 {
        for di in 0..2 {
            for si in 0..2 {
                let exp = dens[di] > 0 && scs[si] == 2;
                let r = business_money::round_amount(nums[ni], dens[di], scs[si]);
                // 1/2->0, 3/2->2, 5/2->2, 7/2->4
                let w = if nums[ni] == 1 { 0 } else if nums[ni] == 7 { 4 } else { 2 };
                let post = if exp { r.rc == 0 && r.minor_units == w } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
