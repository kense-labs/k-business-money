namespace business_money;

import std;
import .internal.business_money_core;

struct RoundedMoney {
    ok:          bool = false,
    rc:          i64  = 0,
    minor_units: i64  = 0,
    scale:       i64  = 0,
}

inline fn money_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_currency_scale"; }
    return "non_positive_divisor";
}

inline fn round_amount(num: i64, den: i64, scale: i64) -> RoundedMoney {
    if !business_money_core::valid_currency_scale(scale) {
        return RoundedMoney { ok: false, rc: 1, .. };
    }
    if den <= 0 {
        return RoundedMoney { ok: false, rc: 2, .. };
    }
    let neg = num < 0;
    let abs_n = if neg { -num } else { num };
    var q = ((abs_n as! u64) / (den as! u64)) as! i64;
    let r = abs_n - q * den;
    let twice_r = r << 1;
    if twice_r > den {
        q += 1;
    } else if twice_r == den {
        if (q % 2) != 0 { q += 1; }
    }
    let out = if neg { -q } else { q };
    return RoundedMoney { ok: true, rc: 0, minor_units: out, scale: scale };
}
