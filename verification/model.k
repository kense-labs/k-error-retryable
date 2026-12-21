import std;
import error_retryable from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0; let codes = [11, 35]; let roots = [11, 5, 35, 0];
    var chain: error_retryable::Frame[>..] = [];
    for depth in 1..5 { for i in 4 { for flag in 2 { for budget in 5 {
        chain.clear();
        for j in depth { chain.push(error_retryable::Frame { code: if j == 0 { roots[i] } else { 11 }, message: "x", line: j, cause: j - 1, .. }); }
        var d = error_retryable::Decision { code: 99, .. };
        let rc = error_retryable::classify_retry(chain, depth - 1, codes[..], flag == 1, budget - 1, d);
        let want = budget != 0 && i != 3; let transient = i == 0 || i == 2;
        var ok = d.code == 99 && d.root == -1 && rc == (if budget == 0 { 4 } else { 1 });
        if want { ok = d.root == 0 && d.code == roots[i] && error_retryable::is_transient(d) == transient && error_retryable::should_retry(d) == (transient && flag == 1 && budget >= 2); }
        law(k, want, rc == 0, ok && chain[0].code == roots[i]); k += 1;
    } } } }
    law(k, true, error_retryable::backoff_ms(3, 100, 1000) == 800, error_retryable::backoff_ms(5, 100, 1000) == 1000);
}
