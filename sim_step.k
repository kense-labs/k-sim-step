namespace sim_step;

import std;
import .internal.sim_step_core;

struct StepSpec {
    accumulator_ms: i64 = 0,
    frame_dt_ms:    i64 = 16,
    fixed_dt_ms:    i64 = 10,
    max_substeps:   i64 = 4,
}

struct StepResult {
    ok:        bool = false,
    rc:        i64  = 0,
    steps_run: i64  = 0,
    rem_ms:    i64  = 0,
}

inline fn step_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_fixed_step_or_limit"; }
    if rc == 2 { return "negative_time_delta"; }
    return "unknown_error";
}

inline fn advance(req: StepSpec&) -> StepResult {
    if req.fixed_dt_ms <= 0 || req.max_substeps <= 0 || req.max_substeps > 32 {
        return StepResult { ok: false, rc: 1, .. };
    }
    if req.accumulator_ms < 0 || req.frame_dt_ms < 0 {
        return StepResult { ok: false, rc: 2, .. };
    }
    let total = req.accumulator_ms + req.frame_dt_ms;
    var steps = sim_step_core::calc_steps(total, req.fixed_dt_ms);
    if steps > req.max_substeps { steps = req.max_substeps; }
    let rem = total - steps * req.fixed_dt_ms;
    return StepResult { ok: true, rc: 0, steps_run: steps, rem_ms: rem };
}
