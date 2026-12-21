namespace business_money_core;

import std;

inline fn valid_currency_scale(scale: i64) -> bool {
    return ((scale as! u64) <= 3) && scale != 1;
}
