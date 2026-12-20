import std;
import ui_focus from "..";

fn main() {
    // 4 items, mask 0b1001 = 9 (items 0 and 3 enabled, 1 and 2 disabled)
    let r = ui_focus::move_focus(4, 0, 9, 1);
    assert(r.ok && r.next_index == 3 && r.steps == 3);

    let e = ui_focus::move_focus(4, 0, 0, 1);
    assert(!e.ok && e.rc == 2);
    assert(ui_focus::focus_diagnostic(e.rc) == "no_focusable_target");

    let r2 = ui_focus::move_focus(4, 0, 9, -1);
    assert(r2.ok && r2.next_index == 3 && r2.steps == 1);
    assert(ui_focus::focus_diagnostic(0) == "ok");
    assert(ui_focus::focus_diagnostic(1) == "invalid_focus_ring");
    assert(ui_focus::focus_diagnostic(2) == "no_focusable_target");
    assert(ui_focus::focus_diagnostic(99) == "unknown_error");
    let cov_r_1 = ui_focus::move_focus(0, 0, 9, 1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
