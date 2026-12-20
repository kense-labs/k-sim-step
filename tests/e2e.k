import std;
import sim_step from "..";

fn main() {
    var s = sim_step::StepSpec { accumulator_ms: 5, frame_dt_ms: 50, fixed_dt_ms: 10, max_substeps: 3 };
    let r = sim_step::advance(s);
    assert(r.ok && r.steps_run == 3 && r.rem_ms == 25);

    var zero = sim_step::StepSpec { accumulator_ms: 0, frame_dt_ms: 0, fixed_dt_ms: 10, max_substeps: 4 };
    let rz = sim_step::advance(zero);
    assert(rz.ok && rz.steps_run == 0 && rz.rem_ms == 0);

    var bad = sim_step::StepSpec { accumulator_ms: 0, frame_dt_ms: -5, fixed_dt_ms: 10, max_substeps: 4 };
    let e = sim_step::advance(bad);
    assert(!e.ok && e.rc == 2);
    assert(sim_step::step_diagnostic(e.rc) == "negative_time_delta");
    assert(sim_step::step_diagnostic(0) == "ok");
    assert(sim_step::step_diagnostic(1) == "invalid_fixed_step_or_limit");
    assert(sim_step::step_diagnostic(2) == "negative_time_delta");
    assert(sim_step::step_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_step::StepSpec { accumulator_ms: 5, frame_dt_ms: 50, fixed_dt_ms: 0, max_substeps: 3 };
    let cov_r_1 = sim_step::advance(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
