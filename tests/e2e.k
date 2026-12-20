import std;
import schema_typescript from "..";

fn main() {
    let flds: schema_typescript::TsFieldSpec[2] = [
        schema_typescript::TsFieldSpec { name: "id", src_type: "i64", optional: false },
        schema_typescript::TsFieldSpec { name: "nick", src_type: "str", optional: true },
    ];
    var out = schema_typescript::TsOutput { .. };
    assert(schema_typescript::export_type("User", flds, out) == 0);
    assert(out.code[..] == "export interface User {\n  id: number;\n  nick?: string;\n}\n");

    let rc_b = schema_typescript::export_type("123Bad", flds, out);
    assert(rc_b == 1 && schema_typescript::typescript_diagnostic(rc_b) == "invalid_identifier");
    print("E2E OK");
}
