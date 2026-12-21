namespace error_retryable;
import std;
// A chain is stored root first. Cause points to an earlier frame or -1.
// Zero line and column mean that the source position is unavailable.
struct Frame { code: i64, message: u8[..255], file: u8[..127] = "", line: i64 = 0, column: i64 = 0, cause: i64 = -1 }
inline fn validate(frames: const Frame[:]) -> i64 {
    for i in frames.len { let f = frames[i];
        if f.code == 0 || f.message.len == 0 || f.line < 0 || f.column < 0 || (f.line == 0 && f.column != 0) { return 1; }
        if f.cause < -1 || f.cause >= i { return 2; }
    }
    return 0;
}
inline fn root_index(frames: const Frame[:], at: i64) -> i64 {
    var pos = at; if pos < 0 || pos >= frames.len { return -1; }
    while frames[pos].cause != -1 { let next = frames[pos].cause; if next < 0 || next >= pos { return -1; } pos = next; }
    return pos;
}
struct Decision { root: i64 = -1, code: i64 = 0, retry: bool = false, transient: bool = false }
inline fn retryable_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 3 { return "unknown frame"; } if rc == 4 { return "invalid attempt budget"; } return "invalid chain"; }
// The caller supplies the transient root codes, replay safety, and remaining retries.
inline fn classify_retry(frames: const Frame[:], at: i64, codes: const i64[:], safe: bool, remaining: i64, out: Decision&) -> i64 {
    if remaining < 0 { return 4; } let rc = validate(frames); if rc != 0 { return rc; }
    let root = root_index(frames, at); if root < 0 { return 3; }
    let code = frames[root].code; var found = false; for c in codes { if c == code { found = true; break; } }
    out.root = root; out.code = code; out.transient = found; out.retry = found && safe && remaining > 0; return 0;
}
