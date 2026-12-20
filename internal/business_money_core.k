namespace business_money_core;

import std;

fn valid_currency_scale(scale: i64) -> bool {
    return scale == 0 || scale == 2 || scale == 3;
}
