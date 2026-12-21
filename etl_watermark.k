namespace etl_watermark;

import std;
import .internal.etl_watermark_core;

struct Watermark {
    current:  i64 = 0,
    max_seen: i64 = 0,
    max_ooo:  i64 = 2,
}

struct MarkReply {
    ok:        bool = false,
    rc:        i64  = 0,
    advanced:  bool = false,
    watermark: i64  = 0,
}

inline fn watermark_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative event timestamp or out-of-order bound";
}

inline fn advance_mark(wm: Watermark&, event_ts: i64) -> MarkReply {
    if event_ts < 0 || wm.max_ooo < 0 {
        return MarkReply { ok: false, rc: 1, advanced: false, watermark: wm.current };
    }
    wm.max_seen = etl_watermark_core::max_i64(wm.max_seen, event_ts);
    let cand = wm.max_seen - wm.max_ooo;
    if cand > wm.current {
        wm.current = cand;
        return MarkReply { ok: true, rc: 0, advanced: true, watermark: wm.current };
    }
    return MarkReply { ok: true, rc: 0, advanced: false, watermark: wm.current };
}
