namespace publish_pdfannot_core;

import std;

inline fn valid_annot_kind(k: i64) -> bool {
    return k >= 1 && k <= 3; // 1=Text, 2=Highlight, 3=Link
}
