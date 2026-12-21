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

inline fn export_type(iface_name: const u8[:], fields: const TsFieldSpec[:], out: TsOutput&) -> i64 {
    out = TsOutput { .. };
    if !schema_typescript_core::is_ident(iface_name) {
        return 1;
    }
    var buf = str("export interface ");
    buf.append(iface_name);
    buf.append(" {\n");
    for i in fields.len {
        let f = fields[i];
        if !schema_typescript_core::is_ident(f.name[..]) {
            return 1;
        }
        let ts_t = schema_typescript_core::map_ts_type(f.src_type[..]);
        if ts_t.len == 0 {
            return 2;
        }
        buf.append("  ");
        buf.append(f.name[..]);
        if f.optional {
            buf.push(63);
        }
        buf.append(": ");
        buf.append(ts_t);
        buf.append(";\n");
    }
    buf.append("}\n");
    if buf.len > 255 {
        return 3;
    }
    out = TsOutput { code: buf[..], field_count: fields.len };
    return 0;
}
