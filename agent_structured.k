namespace agent_structured;

import std;
import .internal.agent_structured_core;

struct StructCheck {
    ok:           bool = false,
    rc:           i64  = 0,
    field_count:  i64  = 0,
    has_required: bool = false,
}

inline fn structured_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "output is not a JSON object"; }
    if rc == 2 { return "unbalanced braces or too few fields"; }
    return "required field missing from structured output";
}

inline fn parse_output(json_text: const u8[:], required_key: const u8[:], min_fields: i64) -> StructCheck {
    if json_text.len < 2 || json_text[0] != 123 || json_text[json_text.len - 1] != 125 || min_fields < 0 {
        return StructCheck { ok: false, rc: 1, .. };
    }
    var depth:  i64 = 0;
    var colons: i64 = 0;
    var in_str = false;
    for i in 0..json_text.len {
        let b = json_text[i];
        if b == 34 { in_str = !in_str; }
        else if !in_str {
            if b == 123 { depth += 1; }
            else if b == 125 {
                depth -= 1;
                if depth < 0 { return StructCheck { ok: false, rc: 2, .. }; }
            } else if b == 58 && depth == 1 {
                colons += 1;
            }
        }
    }
    if in_str { return StructCheck { ok: false, rc: 2, .. }; }
    if depth != 0 || colons < min_fields {
        return StructCheck { ok: false, rc: 2, field_count: colons, .. };
    }
    let has_req = agent_structured_core::contains_sub(json_text, required_key);
    if !has_req {
        return StructCheck { ok: false, rc: 3, field_count: colons, has_required: false };
    }
    return StructCheck { ok: true, rc: 0, field_count: colons, has_required: true };
}
