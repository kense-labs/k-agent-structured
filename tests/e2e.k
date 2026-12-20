import std;
import agent_structured from "..";

fn main() {
    let r = agent_structured::parse_output("{\"answer\":42,\"ok\":true}", "\"answer\"", 2);
    assert(r.ok && r.field_count == 2 && r.has_required);

    let miss = agent_structured::parse_output("{\"x\":1}", "\"answer\"", 1);
    assert(!miss.ok && miss.rc == 3);
    assert(agent_structured::structured_diagnostic(miss.rc) == "required field missing from structured output");

    let b1 = agent_structured::parse_output("[]", "\"a\"", 1);
    assert(!b1.ok && b1.rc == 1);
    let b2 = agent_structured::parse_output("{\"a\":1}", "\"a\"", 2);
    assert(!b2.ok && b2.rc == 2);
    let b3_long = agent_structured::parse_output("{\"xxxxxxxx\":1}", "\"answer\"", 1);
    assert(!b3_long.ok && b3_long.rc == 3);
    assert(agent_structured::structured_diagnostic(0) == "ok");
    assert(agent_structured::structured_diagnostic(1) == "output is not a JSON object");
    assert(agent_structured::structured_diagnostic(2) == "unbalanced braces or too few fields");
    print("E2E OK");
}
