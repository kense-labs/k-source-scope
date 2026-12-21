namespace source_scope;

import std;
import .internal.source_scope_core;

struct ScopeStack {
    count:   i64          = 0,
    depths:  i64[16]      = [0; 16],
    names:   u8[..31][16] = [""; 16],
    sym_ids: i64[16]      = [0; 16],
}

struct LookupOut {
    ok:     bool = false,
    rc:     i64  = 0,
    sym_id: i64  = 0,
    depth:  i64  = -1,
}

fn scope_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_identifier_name"; }
    if rc == 2 { return "identifier_not_in_scope"; }
    return "unknown_error";
}

fn bind(st: ScopeStack&, depth: i64, name: const u8[:], sym_id: i64) -> bool {
    if st.count >= 16 || depth < 0 || !source_scope_core::valid_sym(name) || sym_id <= 0 { return false; }
    let i = st.count;
    st.depths[(i) & 15] = depth;
    st.names[i] = name;
    st.sym_ids[(i) & 15] = sym_id;
    st.count = i + 1;
    return true;
}

fn lookup_name(st: ScopeStack&, name: const u8[:]) -> LookupOut {
    if !source_scope_core::valid_sym(name) {
        return LookupOut { ok: false, rc: 1, .. };
    }
    var i = st.count - 1;
    while i >= 0 {
        if st.names[i][..] == name {
            return LookupOut { ok: true, rc: 0, sym_id: st.sym_ids[(i) & 15], depth: st.depths[(i) & 15] };
        }
        i -= 1;
    }
    return LookupOut { ok: false, rc: 2, .. };
}
