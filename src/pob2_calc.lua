local M = {}

function M.compute_dps(avg_hit, cast_rate, crit_chance_pct, crit_bonus_pct)
    local p = math.min(math.max(crit_chance_pct / 100.0, 0.0), 1.0)
    local eff_mult = 1.0 + p * (crit_bonus_pct / 100.0)
    return avg_hit * cast_rate * eff_mult
end

function M.evaluate_build(spec)
    local dps = M.compute_dps(spec.avg_hit, spec.cast_rate, spec.crit_pct, spec.crit_bonus)
    local unreserved_spirit = spec.spirit_total - spec.spirit_reserved
    local total_pool = spec.life + spec.energy_shield
    return {
        full_dps = math.floor(dps * 10 + 0.5) / 10,
        unreserved_spirit = unreserved_spirit,
        spirit_valid = unreserved_spirit >= 0,
        defensive_pool = total_pool,
    }
end

return M
