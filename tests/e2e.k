import std;
import etl_watermark from "..";

fn main() {
    var wm = etl_watermark::Watermark { current: 5, max_seen: 7, max_ooo: 2 };
    let r1 = etl_watermark::advance_mark(wm, 10);
    assert(r1.ok && r1.advanced && r1.watermark == 8);
    let r2 = etl_watermark::advance_mark(wm, 3);
    assert(r2.ok && !r2.advanced && r2.watermark == 8);

    let bad = etl_watermark::advance_mark(wm, -1);
    assert(!bad.ok && bad.rc == 1 && wm.current == 8);
    assert(etl_watermark::watermark_diagnostic(bad.rc) == "negative event timestamp or out-of-order bound");
    print("E2E OK");
}
