import std;
import publish_pdfannot from "..";

fn main() {
    let a = publish_pdfannot::add_annotation(2, 612, 792, 50, 100, 250, 120);
    assert(a.ok && a.kind == 2 && a.area == 4000);

    let out = publish_pdfannot::add_annotation(2, 612, 792, 50, 100, 250, 800);
    assert(!out.ok && out.rc == 2);
    assert(publish_pdfannot::pdfannot_diagnostic(out.rc) == "annotation_rect_outside_page_mediabox");

    let b1 = publish_pdfannot::add_annotation(99, 612, 792, 50, 100, 250, 120);
    assert(!b1.ok && b1.rc == 1);
    assert(publish_pdfannot::pdfannot_diagnostic(0) == "ok");
    assert(publish_pdfannot::pdfannot_diagnostic(1) == "unsupported_annotation_kind");
    print("E2E OK");
}
