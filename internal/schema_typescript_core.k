namespace schema_typescript_core;

import std;

inline fn is_ident(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 31 { return false; }
    let b0 = s[0];
    if !((b0 >= 65 && b0 <= 90) || (b0 >= 97 && b0 <= 122) || b0 == 95) {
        return false;
    }
    for i in 1..s.len {
        let b = s[i];
        if !((b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95) {
            return false;
        }
    }
    return true;
}

inline fn map_ts_type(t: const u8[:]) -> const u8[:] {
    if t == "i64" || t == "f64" { return "number"; }
    if t == "str" || t == "string" { return "string"; }
    if t == "bool" { return "boolean"; }
    return "";
}
