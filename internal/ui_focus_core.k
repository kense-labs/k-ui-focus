namespace ui_focus_core;

fn bit_at(idx: i64) -> i64 {
    var v: i64 = 1;
    for _ in 0..idx { v = v * 2; }
    return v;
}

fn is_enabled(mask: i64, idx: i64) -> bool {
    let b = bit_at(idx);
    return ((mask / b) % 2) == 1;
}
