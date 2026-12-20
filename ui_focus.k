namespace ui_focus;

import std;
import .internal.ui_focus_core;

struct FocusResult {
    ok:         bool = false,
    rc:         i64  = 0,
    next_index: i64  = -1,
    steps:      i64  = 0,
}

fn focus_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_focus_ring"; }
    if rc == 2 { return "no_focusable_target"; }
    return "unknown_error";
}

fn move_focus(count: i64, current: i64, enabled_mask: i64, delta: i64) -> FocusResult {
    if count <= 0 || count > 16 || current < 0 || current >= count || (delta != 1 && delta != -1) {
        return FocusResult { ok: false, rc: 1, .. };
    }
    for step in 1..(count + 1) {
        let raw = current + delta * step;
        let cand = ((raw % count) + count) % count;
        if ui_focus_core::is_enabled(enabled_mask, cand) {
            return FocusResult { ok: true, rc: 0, next_index: cand, steps: step };
        }
    }
    return FocusResult { ok: false, rc: 2, .. };
}
