import std;
import error_retryable from "..";
fn main() {
    var frames = [error_retryable::Frame { code: 503, message: "down", .. }, error_retryable::Frame { code: 400, message: "load", cause: 0, file: "a.k", line: 2, .. }, error_retryable::Frame { code: 9, message: "job", cause: 1, .. }];
    let codes = [429, 503]; var d = error_retryable::Decision { .. };
    assert(error_retryable::classify_retry(frames[..], 2, codes[..], true, 1, d) == 0 && d.retry && d.root == 0 && frames[d.root].message[..] == "down" && frames[1].line == 2);
    assert(error_retryable::retryable_diagnostic(error_retryable::classify_retry(frames[..], 3, codes[..], true, 1, d)) == "unknown frame" && d.retry);
    frames[1].cause = 1; assert(error_retryable::classify_retry(frames[..], 2, codes[..], true, 1, d) == 2 && d.code == 503);
    frames[1].cause = 0; var b = error_retryable::Decision { .. };
    assert(error_retryable::classify_retry(frames[0..1], 0, codes[..], false, 3, b) == 0 && b.transient && !b.retry && d.retry);
    assert(error_retryable::classify_retry(frames[..], 2, codes[..], true, 1, b) == 0 && error_retryable::should_retry(b) && error_retryable::is_transient(b) && b.code == d.code);
    assert(error_retryable::is_transient_code(503, codes[..]) && !error_retryable::is_transient_code(404, codes[..]));
    assert(error_retryable::backoff_ms(0, 100, 1000) == 100 && error_retryable::backoff_ms(3, 100, 1000) == 800 && error_retryable::backoff_ms(5, 100, 1000) == 1000 && error_retryable::backoff_ms(-1, 100, 1000) == 0);
    print("E2E OK");
}
