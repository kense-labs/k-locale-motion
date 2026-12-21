namespace locale_motion;

import std;
import .internal.locale_motion_core;

struct MotionPlan {
    ok:               bool = false,
    rc:               i64  = 0,
    duration_ms:      i64  = 0,
    parallax_allowed: bool = true,
}

inline fn motion_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_motion_duration"; }
    return "unknown_error";
}

// essential: true keeps short fade (<=50ms), false drops to 0ms
inline fn reduce_motion(orig_ms: i64, reduced_pref: bool, essential: bool) -> MotionPlan {
    if orig_ms < 0 || orig_ms > 10000 {
        return MotionPlan { ok: false, rc: 1, .. };
    }
    if reduced_pref {
        let d = if essential { locale_motion_core::min_i64(orig_ms, 50) } else { 0 };
        return MotionPlan { ok: true, rc: 0, duration_ms: d, parallax_allowed: false };
    }
    return MotionPlan { ok: true, rc: 0, duration_ms: orig_ms, parallax_allowed: true };
}
