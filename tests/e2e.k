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
    assert(frontend_fetch::fetch_diagnostic(0) == "ok");
    assert(frontend_fetch::fetch_diagnostic(1) == "request_aborted");
    assert(frontend_fetch::fetch_diagnostic(2) == "invalid_method_or_status");
    assert(frontend_fetch::fetch_diagnostic(3) == "get_request_forbids_body");
    assert(frontend_fetch::fetch_diagnostic(99) == "unknown_error");
    let cov_r_1 = frontend_fetch::send_request(2, -1, false, 201);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
