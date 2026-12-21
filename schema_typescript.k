namespace schema_typescript;

import std;
import .internal.schema_typescript_core;

struct TsFieldSpec {
    name:     u8[..23] = "",
    src_type: u8[..15] = "",
    optional: bool     = false,
}

struct TsOutput {
    code:        u8[..255] = "",
    field_count: i64       = 0,
}

inline fn typescript_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_identifier"; }
    if rc == 2 { return "unsupported_field_type"; }
    return "output_overflow";
}

inline fn is_valid_ts_ident(name: const u8[:]) -> bool {
    return schema_typescript_core::is_ident(name);
}

inline fn map_ts_type(src_type: const u8[:]) -> const u8[:] {
    return schema_typescript_core::map_ts_type(src_type);
}

inline fn _export_iface(iface_name: const u8[:], fields: const TsFieldSpec[:], readonly_fields: bool, out: TsOutput&) -> i64 {
    out = TsOutput { .. };
    if !schema_typescript_core::is_ident(iface_name) {
        return 1;
    }
    var code: u8[..255] = "";
    if !schema_typescript_core::append_checked(code, "export interface ") { return 3; }
    if !schema_typescript_core::append_checked(code, iface_name) { return 3; }
    if !schema_typescript_core::append_checked(code, " {\n") { return 3; }
    for i in fields.len {
        let f = fields[i];
        if !schema_typescript_core::is_ident(f.name[..]) {
            return 1;
        }
        let ts_t = schema_typescript_core::map_ts_type(f.src_type[..]);
        if ts_t.len == 0 {
            return 2;
        }
        if readonly_fields {
            if !schema_typescript_core::append_checked(code, "  readonly ") { return 3; }
        } else {
            if !schema_typescript_core::append_checked(code, "  ") { return 3; }
        }
        if !schema_typescript_core::append_checked(code, f.name[..]) { return 3; }
        if f.optional {
            if !schema_typescript_core::append_checked(code, "?") { return 3; }
        }
        if !schema_typescript_core::append_checked(code, ": ") { return 3; }
        if !schema_typescript_core::append_checked(code, ts_t) { return 3; }
        if !schema_typescript_core::append_checked(code, ";\n") { return 3; }
    }
    if !schema_typescript_core::append_checked(code, "}\n") { return 3; }
    out = TsOutput { code: code[..], field_count: fields.len };
    return 0;
}

inline fn export_type(iface_name: const u8[:], fields: const TsFieldSpec[:], out: TsOutput&) -> i64 {
    return _export_iface(iface_name, fields, false, out);
}

inline fn export_readonly_type(iface_name: const u8[:], fields: const TsFieldSpec[:], out: TsOutput&) -> i64 {
    return _export_iface(iface_name, fields, true, out);
}

inline fn export_type_alias(alias_name: const u8[:], src_type: const u8[:], out: TsOutput&) -> i64 {
    out = TsOutput { .. };
    if !schema_typescript_core::is_ident(alias_name) {
        return 1;
    }
    let ts_t = schema_typescript_core::map_ts_type(src_type);
    if ts_t.len == 0 {
        return 2;
    }
    var code: u8[..255] = "";
    if !schema_typescript_core::append_checked(code, "export type ") { return 3; }
    if !schema_typescript_core::append_checked(code, alias_name) { return 3; }
    if !schema_typescript_core::append_checked(code, " = ") { return 3; }
    if !schema_typescript_core::append_checked(code, ts_t) { return 3; }
    if !schema_typescript_core::append_checked(code, ";\n") { return 3; }
    out = TsOutput { code: code[..], field_count: 1 };
    return 0;
}
