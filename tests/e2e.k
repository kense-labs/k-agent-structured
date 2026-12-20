import std;
import agent_structured from "..";

fn main() {
    let r = agent_structured::parse_output("{\"answer\":42,\"ok\":true}", "\"answer\"", 2);
    assert(r.ok && r.field_count == 2 && r.has_required);

    let miss = agent_structured::parse_output("{\"x\":1}", "\"answer\"", 1);
    assert(!miss.ok && miss.rc == 3);
    assert(agent_structured::structured_diagnostic(miss.rc) == "required field missing from structured output");
    print("E2E OK");
}
