import std;
import etl_watermark from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cur in 1..4 {
        for ooo in 0..3 {
            for ts in -1..6 {
                var wm = etl_watermark::Watermark { current: cur, max_seen: cur + ooo, max_ooo: ooo };
                let exp = ts >= 0;
                let ms = if ts > (cur + ooo) { ts } else { cur + ooo };
                let cand = ms - ooo;
                let wadv = exp && cand > cur;
                let wcur = if wadv { cand } else { cur };
                let r = etl_watermark::advance_mark(wm, ts);
                let post = if exp {
                    r.rc == 0 && r.advanced == wadv && r.watermark == wcur && wm.current >= cur
                } else {
                    r.rc > 0 && wm.current == cur
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
