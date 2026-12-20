namespace frontend_fetch_core;

fn is_ok_status(status: i64) -> bool { return status >= 200 && status <= 299; }
fn valid_method(m: i64) -> bool { return m >= 1 && m <= 4; } // 1=GET,2=POST,3=PUT,4=DELETE
