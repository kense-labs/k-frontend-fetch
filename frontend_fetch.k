namespace frontend_fetch;

import std;
import .internal.frontend_fetch_core;

struct FetchResult {
    ok:      bool = false,
    rc:      i64  = 0,
    http_ok: bool = false,
    status:  i64  = 0,
}

inline fn fetch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "request_aborted"; }
    if rc == 2 { return "invalid_method_or_status"; }
    if rc == 3 { return "get_request_forbids_body"; }
    return "unknown_error";
}

inline fn send_request(method: i64, body_len: i64, aborted: bool, status: i64) -> FetchResult {
    if aborted {
        return FetchResult { ok: false, rc: 1, .. };
    }
    if !frontend_fetch_core::valid_method(method) || body_len < 0 || status < 100 || status > 599 {
        return FetchResult { ok: false, rc: 2, .. };
    }
    if method == 1 && body_len > 0 {
        return FetchResult { ok: false, rc: 3, .. };
    }
    return FetchResult { ok: true, rc: 0, http_ok: frontend_fetch_core::is_ok_status(status), status: status };
}
