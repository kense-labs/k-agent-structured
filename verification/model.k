import std;
import agent_structured from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ji in 0..4 {
        let js = if ji == 0 { "{\"k\":1}" } else if ji == 1 { "{\"k\":1,\"v\":2}" } else if ji == 2 { "{\"x\":1}" } else { "notjson" };
        for mf in 1..3 {
            let res = agent_structured::parse_output(js, "\"k\"", mf);
            let expected = (ji == 0 && mf <= 1) || (ji == 1 && mf <= 2);
            let post = if expected {
                res.rc == 0 && res.has_required && res.field_count >= mf
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
