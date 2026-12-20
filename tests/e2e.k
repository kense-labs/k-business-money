import std;
import business_money from "..";

fn main() {
    // Banker's rounding: 5/2 = 2.5 -> 2 (even), 7/2 = 3.5 -> 4 (even)
    let r1 = business_money::round_amount(5, 2, 2);
    assert(r1.ok && r1.minor_units == 2);
    let r2 = business_money::round_amount(7, 2, 2);
    assert(r2.ok && r2.minor_units == 4);

    let bad = business_money::round_amount(5, 0, 2);
    assert(!bad.ok && bad.rc == 2);
    assert(business_money::money_diagnostic(bad.rc) == "non_positive_divisor");

    let b1 = business_money::round_amount(5, 2, 9);
    assert(!b1.ok && b1.rc == 1);
    assert(business_money::money_diagnostic(0) == "ok");
    assert(business_money::money_diagnostic(1) == "unsupported_currency_scale");
    print("E2E OK");
}
