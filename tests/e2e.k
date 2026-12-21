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

    let f_bool: schema_typescript::TsFieldSpec[1] = [schema_typescript::TsFieldSpec { name: "active", src_type: "bool", optional: false }];
    assert(schema_typescript::export_type("Flag", f_bool, out) == 0 && out.code[..] == "export interface Flag {\n  active: boolean;\n}\n");
    let f_badn: schema_typescript::TsFieldSpec[1] = [schema_typescript::TsFieldSpec { name: "1bad", src_type: "i64", optional: false }];
    assert(schema_typescript::export_type("User", f_badn, out) == 1);
    let f_badt: schema_typescript::TsFieldSpec[1] = [schema_typescript::TsFieldSpec { name: "x", src_type: "bytes", optional: false }];
    assert(schema_typescript::export_type("User", f_badt, out) == 2);
    let f_big: schema_typescript::TsFieldSpec[8] = [
        schema_typescript::TsFieldSpec { name: "very_long_field_name_01", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_02", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_03", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_04", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_05", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_06", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_07", src_type: "string", optional: true },
        schema_typescript::TsFieldSpec { name: "very_long_field_name_08", src_type: "string", optional: true },
    ];
    assert(schema_typescript::export_type("BigIface", f_big, out) == 3);
    assert(schema_typescript::typescript_diagnostic(2) == "unsupported_field_type");
    assert(schema_typescript::typescript_diagnostic(3) == "output_overflow");

    assert(schema_typescript::is_valid_ts_ident("User_1"));
    assert(!schema_typescript::is_valid_ts_ident("1User"));
    assert(schema_typescript::map_ts_type("u8[]") == "Uint8Array");
    assert(schema_typescript::map_ts_type("i32") == "number");
    assert(schema_typescript::map_ts_type("blob") == "");

    assert(schema_typescript::export_readonly_type("Flag", f_bool, out) == 0);
    assert(out.code[..] == "export interface Flag {\n  readonly active: boolean;\n}\n");

    assert(schema_typescript::export_type_alias("UserId", "i64", out) == 0);
    assert(out.code[..] == "export type UserId = number;\n");
    assert(schema_typescript::export_type_alias("9Bad", "i64", out) == 1);
    assert(schema_typescript::export_type_alias("BadT", "blob", out) == 2);
    print("E2E OK");
}
