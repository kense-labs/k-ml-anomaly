import std;
import math;
import ml_anomaly from "..";

fn main() {
    let base = [9.0, 10.0, 11.0, 10.0];
    let ok_q = ml_anomaly::score_anomaly(base[..], 10.2, 3.0);
    let bad_q = ml_anomaly::score_anomaly(base[..], 25.0, 3.0);
    assert(ok_q.ok && !ok_q.is_anomaly && bad_q.ok && bad_q.is_anomaly && bad_q.score > 10.0);

    let flat = [5.0, 5.0, 5.0];
    let err = ml_anomaly::score_anomaly(flat[..], 5.0, 3.0);
    assert(!err.ok && err.rc == 2);
    assert(ml_anomaly::anomaly_diagnostic(err.rc) == "zero baseline variance");

    let s1 = [1.0];
    let b1 = ml_anomaly::score_anomaly(s1[..], 1.0, 3.0);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_anomaly::anomaly_diagnostic(0) == "ok");
    assert(ml_anomaly::anomaly_diagnostic(1) == "need at least 2 baseline points and positive threshold");
    print("E2E OK");
}
