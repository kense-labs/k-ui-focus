import std;
import ui_focus from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn bit_on(mask: i64, idx: i64) -> bool {
    var b: i64 = 1;
    for _ in 0..idx { b = b * 2; }
    return ((mask / b) % 2) == 1;
}

fn main() {
    var idx: i64 = 0;
    for mask_i in 0..4 {
        for cur in 0..4 {
            for dir_i in 0..3 {
                let mask = if mask_i == 0 { 0 } else if mask_i == 1 { 5 } else if mask_i == 2 { 10 } else { 15 };
                let delta = if dir_i == 0 { 1 } else if dir_i == 1 { -1 } else { 0 };
                let valid_arg = delta == 1 || delta == -1;
                let exp = valid_arg && mask > 0;
                let r = ui_focus::move_focus(4, cur, mask, delta);
                let post = if exp {
                    r.rc == 0 && r.next_index >= 0 && r.next_index < 4 && bit_on(mask, r.next_index) && r.steps >= 1 && r.steps <= 4
                } else {
                    r.rc > 0 && r.next_index == -1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
