namespace ml_anomaly_core;

import std;
import math;

inline fn fit_normal_scale(train: const f64[:], n: i64, mu: f64&, sd: f64&) {
    var m = 0.0;
    for i in 0..n { m += train[i]; }
    m /= (n * 1.0);
    var v = 0.0;
    for i in 0..n { let d = train[i] - m; v += d * d; }
    mu = m;
    sd = sqrt(v / (n * 1.0));
}
