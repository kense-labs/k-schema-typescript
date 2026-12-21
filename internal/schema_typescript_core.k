namespace schema_typescript_core;

import std;

inline fn is_ident(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 31 { return false; }
    let b0 = s[0];
    if !((b0 >= 65 && b0 <= 90) || (b0 >= 97 && b0 <= 122) || b0 == 95) {
        return false;
    }
    var i: i64 = 1;
    while i < s.len {
        let b = s[i];
        if !((b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95) {
            return false;
        }
        i += 1;
    }
    return true;
}

inline fn map_ts_type(t: const u8[:]) -> const u8[:] {
    if t == "i64" || t == "f64" || t == "i32" || t == "u64" || t == "f32" { return "number"; }
    if t == "str" || t == "string" { return "string"; }
    if t == "bool" { return "boolean"; }
    if t == "u8[]" { return "Uint8Array"; }
    if t == "null" { return "null"; }
    if t == "any" { return "unknown"; }
    return "";
}

inline fn append_checked(dst: u8[..255]&, src: const u8[:]) -> bool {
    if dst.len + src.len > 255 {
        return false;
    }
    dst.append(src);
    return true;
}
