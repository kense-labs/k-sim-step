namespace sim_step_core;

import std;

inline fn calc_steps(total_ms: i64, fixed_ms: i64) -> i64 {
    return total_ms / fixed_ms;
}
