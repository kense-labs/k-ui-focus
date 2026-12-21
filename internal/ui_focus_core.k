namespace ui_focus_core;

inline fn bit_at(idx: i64) -> i64 {
    return 1 << idx;
}

inline fn is_enabled(mask: i64, idx: i64) -> bool {
    return (mask & bit_at(idx)) != 0;
}
