namespace publish_pdfannot;

import std;
import .internal.publish_pdfannot_core;

struct AnnotPlacement {
    ok:   bool = false,
    rc:   i64  = 0,
    kind: i64  = 0,
    area: i64  = 0,
}

inline fn pdfannot_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_annotation_kind"; }
    return "annotation_rect_outside_page_mediabox";
}

inline fn add_annotation(kind: i64, page_w: i64, page_h: i64, x0: i64, y0: i64, x1: i64, y1: i64) -> AnnotPlacement {
    if !publish_pdfannot_core::valid_annot_kind(kind) {
        return AnnotPlacement { ok: false, rc: 1, .. };
    }
    if x0 < 0 || y0 < 0 || x1 <= x0 || y1 <= y0 || x1 > page_w || y1 > page_h {
        return AnnotPlacement { ok: false, rc: 2, .. };
    }
    return AnnotPlacement { ok: true, rc: 0, kind: kind, area: (x1 - x0) * (y1 - y0) };
}
