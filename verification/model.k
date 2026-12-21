import std;
import schema_typescript from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for name_ok in 2 {
        for ftype_i in 4 {
            for opt in 2 {
                for fname_ok in 2 {
                    let iname = if name_ok == 1 { "Order" } else { "9Order" };
                    let fname = if fname_ok == 1 { "total" } else { "bad-name" };
                    let ft = if ftype_i == 0 { "i64" } else if ftype_i == 1 { "str" } else if ftype_i == 2 { "bool" } else { "blob" };
                    let flds: schema_typescript::TsFieldSpec[1] = [
                        schema_typescript::TsFieldSpec { name: fname, src_type: ft, optional: opt == 1 },
                    ];
                    let expected = name_ok == 1 && fname_ok == 1 && ftype_i < 3;
                    var out1 = schema_typescript::TsOutput { .. };
                    var out2 = schema_typescript::TsOutput { .. };
                    let rc1 = schema_typescript::export_type(iname, flds, out1);
                    let rc2 = schema_typescript::export_readonly_type(iname, flds, out2);
                    let actual = rc1 == 0;
                    let post = if expected {
                        rc2 == 0 && find(out2.code[..], "readonly ") > 0 && (opt == 0 || find(out1.code[..], "?:") > 0)
                            && schema_typescript::is_valid_ts_ident(iname)
                            && schema_typescript::map_ts_type(ft).len > 0
                    } else {
                        out1.field_count == 0 && rc1 != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
    var aout = schema_typescript::TsOutput { .. };
    let arc = schema_typescript::export_type_alias("UserId", "i64", aout);
    law(idx, true, arc == 0, aout.code[..] == "export type UserId = number;\n");
}
