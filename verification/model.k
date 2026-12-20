import std;
import publish_pdfannot from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ks:  const i64[2] = [0, 1];
    let x1s: const i64[2] = [50, 100];
    let y1s: const i64[4] = [0, 50, 100, 120];
    for ki in 0..2 {
        for xi in 0..2 {
            for yi in 0..4 {
                let exp = ks[ki] == 1 && x1s[xi] > 0 && x1s[xi] <= 100 && y1s[yi] > 0 && y1s[yi] <= 100;
                let r = publish_pdfannot::add_annotation(ks[ki], 100, 100, 0, 0, x1s[xi], y1s[yi]);
                let post = if exp { r.rc == 0 && r.area == x1s[xi] * y1s[yi] } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
