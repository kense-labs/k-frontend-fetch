import std;
import frontend_fetch from "..";

fn main() {
    let r = frontend_fetch::send_request(2, 64, false, 201);
    assert(r.ok && r.http_ok && r.status == 201);

    let ab = frontend_fetch::send_request(1, 0, true, 200);
    assert(!ab.ok && ab.rc == 1);
    assert(frontend_fetch::fetch_diagnostic(ab.rc) == "request_aborted");

    let gb = frontend_fetch::send_request(1, 10, false, 200);
    assert(!gb.ok && gb.rc == 3);
    print("E2E OK");
}
