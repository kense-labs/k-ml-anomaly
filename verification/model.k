import std;
import ml_anomaly from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for flat in 0..2 {
            for far in 0..2 {
                var b: f64[>..] = [];
                for i in 0..n { b.push(if flat == 1 { 1.0 } else { i * 1.0 }); }
                let q = if far == 1 { 50.0 } else { 0.5 };
                let res = ml_anomaly::score_anomaly(b[..], q, 3.0);
                let expected = n >= 2 && flat == 0;
                let post = if expected {
                    res.rc == 0 && res.score >= 0.0 && res.is_anomaly == (far == 1)
                } else {
                    res.rc > 0
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
