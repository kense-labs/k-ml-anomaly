namespace ml_anomaly;

import std;
import math;
import .internal.ml_anomaly_core;

struct AnomalyScore {
    ok:         bool = false,
    rc:         i64  = 0,
    score:      f64  = 0.0,
    is_anomaly: bool = false,
}

inline fn anomaly_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 2 baseline points and positive threshold"; }
    return "zero baseline variance";
}

inline fn score_anomaly(baseline: const f64[:], query: f64, thresh: f64) -> AnomalyScore {
    let n = baseline.len;
    if n < 2 || thresh <= 0.0 {
        return AnomalyScore { ok: false, rc: 1, .. };
    }
    var mu = 0.0;
    var sd = 0.0;
    ml_anomaly_core::fit_normal_scale(baseline, n, mu, sd);
    if sd <= 1.0e-12 {
        return AnomalyScore { ok: false, rc: 2, .. };
    }
    let z = abs(query - mu) / sd;
    return AnomalyScore { ok: true, rc: 0, score: z, is_anomaly: z > thresh };
}
