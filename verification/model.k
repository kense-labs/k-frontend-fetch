import std;
import frontend_fetch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ab in 0..2 {
        for m in 0..3 {
            for bl in 0..2 {
                for st_i in 0..3 {
                    let st = if st_i == 0 { 0 } else if st_i == 1 { 200 } else { 404 };
                    let exp = ab == 0 && (m == 1 || m == 2) && st >= 100 && !(m == 1 && bl > 0);
                    let r = frontend_fetch::send_request(m, bl * 10, ab == 1, st);
                    let post = if exp {
                        r.rc == 0 && r.status == st && r.http_ok == (st == 200)
                    } else {
                        r.rc > 0 && r.status == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
