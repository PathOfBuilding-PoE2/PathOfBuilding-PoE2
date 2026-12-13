package.path = "./src/?.lua;" .. package.path
local calc = require("pob2_calc")

local sample = {
    avg_hit = 8071.0,
    cast_rate = 3.17,
    crit_pct = 24.0,
    crit_bonus = 100.0,
    spirit_total = 188,
    spirit_reserved = 170,
    life = 1,
    energy_shield = 4711,
}

local out = calc.evaluate_build(sample)
print(string.format(
    "PoB2-Calc | full_dps=%.1f | spirit_free=%d (ok=%s) | ehp_base=%d",
    out.full_dps, out.unreserved_spirit, tostring(out.spirit_valid), out.defensive_pool
))
