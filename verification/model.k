import std;
import locale_motion from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for d_i in 0..6 {
        for red in 0..2 {
            for ess in 0..2 {
                let dur = if d_i == 0 { -5 } else if d_i == 1 { 0 } else if d_i == 2 { 30 } else if d_i == 3 { 200 } else if d_i == 4 { 1000 } else { 20000 };
                let exp = dur >= 0 && dur <= 10000;
                let r = locale_motion::reduce_motion(dur, red == 1, ess == 1);
                let ed = if !exp { 0 } else if red == 0 { dur } else if ess == 1 { if dur < 50 { dur } else { 50 } } else { 0 };
                let post = if exp {
                    r.rc == 0 && r.duration_ms == ed && r.parallax_allowed == (red == 0)
                } else {
                    r.rc == 1 && r.duration_ms == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
