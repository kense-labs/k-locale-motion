import std;
import locale_motion from "..";

fn main() {
    let r = locale_motion::reduce_motion(300, true, false);
    assert(r.ok && r.duration_ms == 0 && !r.parallax_allowed);

    let bad = locale_motion::reduce_motion(-10, false, false);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_motion::motion_diagnostic(bad.rc) == "invalid_motion_duration");

    let ess = locale_motion::reduce_motion(300, true, true);
    assert(ess.ok && ess.duration_ms == 50 && !ess.parallax_allowed);
    assert(locale_motion::motion_diagnostic(0) == "ok");
    assert(locale_motion::motion_diagnostic(1) == "invalid_motion_duration");
    assert(locale_motion::motion_diagnostic(99) == "unknown_error");
    let cov_full = locale_motion::reduce_motion(300, false, false);
    assert(cov_full.ok && cov_full.duration_ms == 300 && cov_full.parallax_allowed);
    print("E2E OK");
}
