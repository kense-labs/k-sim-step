import std;
import sim_step from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dts: i64[4] = [-5, 0, 16, 80];
    let fxs: i64[2] = [0, 10];
    for di in 0..4 {
        for fi in 0..2 {
            let dt = dts[di];
            let fx = fxs[fi];
            var s = sim_step::StepSpec { accumulator_ms: 0, frame_dt_ms: dt, fixed_dt_ms: fx, max_substeps: 3 };
            let res = sim_step::advance(s);
            let exp = (fx > 0) && (dt >= 0);
            let post = if exp {
                res.rc == 0 && res.steps_run <= 3 && (dt > 0 || res.steps_run == 0)
            } else {
                res.rc > 0 && res.steps_run == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
